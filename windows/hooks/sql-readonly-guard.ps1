# PreToolUse guard for Bash / PowerShell: database access must be read-only.
# Any command that touches SQL Server is scanned (inline text plus any -i / -InputFile / < input files).
# Anything that is not provably a plain read is denied. Fails closed: if the SQL cannot be inspected, it is denied.

$ErrorActionPreference = 'Stop'

function Deny([string]$reason) {
    @{
        hookSpecificOutput = @{
            hookEventName            = 'PreToolUse'
            permissionDecision       = 'deny'
            permissionDecisionReason = "Read-only database policy (see CLAUDE.md): $reason"
        }
    } | ConvertTo-Json -Compress -Depth 5
    exit 0
}

try {
    $payload = [Console]::In.ReadToEnd() | ConvertFrom-Json
} catch {
    exit 0  # not a payload we understand; nothing to guard
}

$cmd = [string]$payload.tool_input.command
if ([string]::IsNullOrWhiteSpace($cmd)) { exit 0 }
$cwd = if ($payload.cwd) { [string]$payload.cwd } else { (Get-Location).Path }

# Tools that can reach a database. Only commands mentioning one of these are inspected.
$dbToolPattern = '(?i)\b(sqlcmd|osql|isql|bcp|sqlpackage|Invoke-Sqlcmd|Invoke-DbaQuery|Write-DbaDbTableData|Copy-DbaDbTableData|Write-SqlTableData|SqlConnection|SqlCommand|SqlBulkCopy|OdbcConnection|OleDbConnection|ADODB|pyodbc|pymssql|sqlalchemy|tedious|mssql)\b'
if ($cmd -notmatch $dbToolPattern) { exit 0 }

# Bulk-load / deploy tools and client libraries whose SQL cannot be inspected here.
if ($cmd -match '(?i)\b(bcp|sqlpackage|Write-DbaDbTableData|Copy-DbaDbTableData|Write-SqlTableData|SqlBulkCopy|pyodbc|pymssql|sqlalchemy|tedious|mssql|ADODB|OdbcConnection|OleDbConnection|SqlConnection|SqlCommand)\b') {
    Deny "bulk-copy/deploy tools and ad-hoc client libraries are not allowed; use sqlcmd or Invoke-Sqlcmd with a SELECT."
}

# SQL piped in from another process cannot be inspected.
if ($cmd -match '(?i)\|\s*(sqlcmd|osql|isql)\b') {
    Deny "piping SQL into sqlcmd cannot be inspected; pass it with -Q or -i <file> instead."
}

# Under WSL, Claude Code runs in Linux (so cwd and input paths are Linux paths) while this script runs in
# Windows PowerShell. Map them to Windows paths: /mnt/<drive>/... to <drive>:/..., anything else to
# \\wsl.localhost\<distro>\... (needs WSL_DISTRO_NAME in WSLENV). Paths that cannot be mapped exactly
# (shell variables, ~, backslashes, unknown distro) return $null and are denied rather than guessed,
# since Windows environment values would not match what the Linux shell expands.
$isWsl = $cwd.StartsWith('/')

function ConvertFrom-WslPath([string]$p) {
    if ($p -match '^/mnt/([a-zA-Z])(?:/(.*))?$') { return "$($Matches[1]):/$($Matches[2])" }
    if ([string]::IsNullOrEmpty($env:WSL_DISTRO_NAME)) { return $null }
    return "\\wsl.localhost\$($env:WSL_DISTRO_NAME)" + $p.Replace('/', '\')
}

function Resolve-InputPath([string]$raw) {
    $p = $raw.Trim().Trim('"', "'")
    if ($isWsl) {
        if ($p -match '[$~\\`]') { return $null }
        if (-not $p.StartsWith('/')) { $p = $cwd.TrimEnd('/') + '/' + $p }
        return ConvertFrom-WslPath $p
    }
    $p = [regex]::Replace($p, '\$\{?env:(\w+)\}?', { param($m) [Environment]::GetEnvironmentVariable($m.Groups[1].Value) })
    $p = [regex]::Replace($p, '\$\{?(\w+)\}?', { param($m) [Environment]::GetEnvironmentVariable($m.Groups[1].Value) })
    $p = [Environment]::ExpandEnvironmentVariables($p)
    if ($p.StartsWith('~')) { $p = $HOME + $p.Substring(1) }
    if ($p -match '^/([a-zA-Z])/(.*)$') { $p = "$($Matches[1]):/$($Matches[2])" }  # Git Bash /c/... paths
    if (-not [IO.Path]::IsPathRooted($p)) { $p = Join-Path $cwd $p }
    return $p
}

# Collect SQL from input files referenced by the command.
$inputRefs = @()
foreach ($m in [regex]::Matches($cmd, '(?i)(?:^|\s)(?:-i|-InputFile)\s+("[^"]+"|''[^'']+''|[^\s;|&]+)')) {
    $inputRefs += ($m.Groups[1].Value.Trim('"', "'") -split ',')
}
foreach ($m in [regex]::Matches($cmd, '(?i)\b(?:sqlcmd|osql|isql)\b[^|;&]*?<\s*("[^"]+"|''[^'']+''|[^\s;|&]+)')) {
    $inputRefs += $m.Groups[1].Value
}

$fileSql = ''
foreach ($ref in $inputRefs) {
    $path = Resolve-InputPath $ref
    if (-not $path -or $path -match '\$' -or -not (Test-Path -LiteralPath $path -PathType Leaf)) {
        Deny "input file '$ref' could not be resolved for inspection. Write the file first, then run sqlcmd -i with a literal path (absolute, or relative to the working directory; no variables or ~) in a separate command."
    }
    $fileSql += "`n" + (Get-Content -LiteralPath $path -Raw)
}

# sqlcmd scripting commands that include files, run shell commands, or redirect output.
if (($cmd + "`n" + $fileSql) -match '(?im)(^|[\s"'';])(:r|:!!|!!|:out|:error|:perftrace|:connect|:on\s+error)(?=[\s"'';]|$)') {
    Deny "sqlcmd scripting commands (:r, !!, :out, :connect, ...) are not allowed."
}

function Remove-SqlNoise([string]$sql, [bool]$stripLiterals) {
    $sql = [regex]::Replace($sql, '/\*.*?\*/', ' ', 'Singleline')
    $sql = [regex]::Replace($sql, '--[^\r\n]*', ' ')
    if ($stripLiterals) { $sql = [regex]::Replace($sql, "N?'(?:[^']|'')*'", "''") }
    return $sql
}

# Inline command text is scanned without stripping quotes (shell quotes may hold SQL);
# file contents are real T-SQL, so string literals there are ignored.
$scan = (Remove-SqlNoise $cmd $false) + "`n" + (Remove-SqlNoise $fileSql $true)

$writePattern = '(?i)\b(INSERT|UPDATE|DELETE|MERGE|TRUNCATE|DROP|ALTER|CREATE|GRANT|REVOKE|DENY|EXEC|EXECUTE|INTO|BACKUP|RESTORE|DBCC|BULK|OPENROWSET|OPENQUERY|OPENDATASOURCE|OPENXML|RECONFIGURE|SHUTDOWN|KILL|WRITETEXT|UPDATETEXT|COMMIT|ROLLBACK|SAVE\s+TRAN|BEGIN\s+TRAN|BEGIN\s+TRANSACTION|DISABLE\s+TRIGGER|ENABLE\s+TRIGGER|SETUSER|EXECUTE\s+AS|REVERT|sp_\w+|xp_\w+|NEXT\s+VALUE\s+FOR)\b'
$hit = [regex]::Match($scan, $writePattern)
if ($hit.Success) {
    Deny "found '$($hit.Value)'. Only plain SELECT / WITH ... SELECT reads are allowed (no DML, DDL, EXEC, SELECT INTO, transactions or system procs)."
}

exit 0
