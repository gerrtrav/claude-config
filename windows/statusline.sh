#!/usr/bin/env bash
#
# Claude Code status line (same file in WSL and Windows Git Bash; uses jq when installed):
#   user@host:~/path (branch*↑1↓2) SPPRO-1234 [Model] +120/-34
#   ctx ▋░░░░░░░ NN% (used/size)   5h ███▍░░░░ NN% 2h15m   wk █▏░░░░░░ NN% 3d4h
#
# - Bars: green < 50%, yellow < 80%, red >= 80%. When the payload has no rate limits yet
#   (e.g. right after /clear), the last known values are reused until their reset time passes.
# - The time after each limit's percentage is how long until it resets (Nm under an hour, NhMm under a day, NdNh beyond).
# - Branch is red with ⚠ on master/main (no code changes there without permission).
# - * = uncommitted changes, ↑/↓ = commits ahead of/behind upstream.
# - Jira key (SPPRO-, EC-, ITHD-, ...) is pulled from the branch name.

input=$(cat)
printf '%s' "$input" > "$HOME/.claude/statusline-last.json" 2>/dev/null

# Fields are joined with \x1f, not a tab: tab is IFS whitespace, so empty fields would collapse
# and shift every later value one slot left (wk ended up in 5h after /clear).
if command -v jq >/dev/null 2>&1 && [[ -z $STATUSLINE_NO_JQ ]]; then
    fields=$(jq -r '[
        (.workspace.current_dir // .cwd // ""),
        (.model.display_name // ""),
        (.context_window.used_percentage // ""),
        (.context_window.total_input_tokens // ""),
        (.context_window.context_window_size // ""),
        (.rate_limits.five_hour.used_percentage // ""),
        (.rate_limits.five_hour.resets_at // ""),
        (.rate_limits.seven_day.used_percentage // ""),
        (.rate_limits.seven_day.resets_at // ""),
        (.cost.total_lines_added // ""),
        (.cost.total_lines_removed // "")
    ] | map(tostring) | join("\u001f")' <<< "$input")
else
    # No jq (Windows Git Bash): pull the few values we need out with grep/sed.
    # Drop whitespace outside strings so the patterns below match compact and pretty JSON alike.
    flat=$(tr -d '\r\n' <<< "$input" | awk '{
        out = ""; q = 0
        for (i = 1; i <= length($0); i++) {
            c = substr($0, i, 1)
            if (q) { out = out c; if (c == "\\") { i++; out = out substr($0, i, 1) } else if (c == "\"") q = 0 }
            else if (c == "\"") { q = 1; out = out c }
            else if (c != " " && c != "\t") out = out c
        }
        print out
    }')
    obj() { grep -o "\"$1\":{[^{}]*}" <<< "${2:-$flat}" | head -n 1; }   # innermost-level object
    num() { grep -o "\"$1\":[0-9.]*" <<< "$2" | head -n 1 | cut -d: -f2; }
    str() { grep -o "\"$1\":\"\\([^\"\\\\]\\|\\\\.\\)*\"" <<< "$2" | head -n 1 | sed 's/^"[^"]*":"//; s/"$//; s/\\"/"/g; s/\\\\/\\/g'; }
    ctx=$(obj context_window "$(sed 's/"current_usage":{[^{}]*}//' <<< "$flat")")
    workspace=$(obj workspace "$(sed 's/"added_dirs":\[[^]]*\]//; s/"repo":{[^{}]*}//' <<< "$flat")")
    cost=$(obj cost) five_obj=$(obj five_hour) week_obj=$(obj seven_day)
    cwd=$(str current_dir "$workspace"); [[ -z $cwd ]] && cwd=$(str cwd "$flat")
    fields=$(printf '%s\x1f' "$cwd" "$(str display_name "$(obj model)")" \
        "$(num used_percentage "$ctx")" "$(num total_input_tokens "$ctx")" "$(num context_window_size "$ctx")" \
        "$(num used_percentage "$five_obj")" "$(num resets_at "$five_obj")" \
        "$(num used_percentage "$week_obj")" "$(num resets_at "$week_obj")" \
        "$(num total_lines_added "$cost")" "$(num total_lines_removed "$cost")")
fi
IFS=$'\x1f' read -r cwd model used tokens size five five_reset week week_reset added removed <<< "$fields"

# Claude Code sends the model's full window as context_window_size (1M) but works out used_percentage
# against a smaller working limit (400k), so show that limit. STATUSLINE_CONTEXT_LIMIT overrides it.
ctx_limit=${STATUSLINE_CONTEXT_LIMIT:-400000}
[[ $size =~ ^[0-9]+$ && $size -gt $ctx_limit ]] && size=$ctx_limit

# Windows: C:\Users\me\... -> /c/Users/me/... so the ~ shortening matches $HOME.
[[ $cwd == [A-Za-z]:\\* ]] && command -v cygpath >/dev/null 2>&1 && cwd=$(cygpath -u "$cwd")

# Remember the last rate limits; reuse them while the payload lacks them and they haven't reset.
limits_cache="$HOME/.claude/statusline-ratelimits"
now=$(date +%s)
if [[ -f $limits_cache ]]; then
    read -r c_five c_five_reset c_week c_week_reset < "$limits_cache"   # "-" marks an empty field
    [[ $c_five_reset == - ]] && c_five_reset=
    [[ $c_week_reset == - ]] && c_week_reset=
    if [[ -z $five && -n $c_five_reset && $c_five_reset -gt $now ]]; then five=$c_five five_reset=$c_five_reset; fi
    if [[ -z $week && -n $c_week_reset && $c_week_reset -gt $now ]]; then week=$c_week week_reset=$c_week_reset; fi
fi
[[ -n $five || -n $week ]] && printf '%s %s %s %s\n' "${five:--}" "${five_reset:--}" "${week:--}" "${week_reset:--}" > "$limits_cache" 2>/dev/null

human() {
    awk -v n="$1" 'BEGIN {
        if (n >= 1000000) { v = n / 1000000; u = "M" } else if (n >= 1000) { v = n / 1000; u = "k" } else { print n; exit }
        v = sprintf("%.1f", v); sub(/\.0$/, "", v); print v u
    }'
}

# bar PERCENT [WIDTH]: coloured bar with 1/8-cell precision, then the percentage.
bar() {
    awk -v p="$1" -v w="${2:-8}" 'BEGIN {
        if (p < 0) p = 0; if (p > 100) p = 100
        split("▏ ▎ ▍ ▌ ▋ ▊ ▉", part, " ")
        eighths = int(p * w * 8 / 100 + 0.5); full = int(eighths / 8); rem = eighths % 8
        color = p >= 80 ? "31" : (p >= 50 ? "33" : "32")
        s = ""; for (i = 0; i < full; i++) s = s "█"
        cells = full; if (rem > 0) { s = s part[rem]; cells++ }
        e = ""; for (i = cells; i < w; i++) e = e "░"
        printf "\033[%sm%s\033[90m%s\033[0m %.0f%%", color, s, e, p
    }'
}

# resets_in EPOCH: time left before EPOCH, e.g. 45m, 2h15m, 3d4h (empty if unknown or passed).
resets_in() {
    [[ $1 =~ ^[0-9]+$ ]] || return
    local left=$(($1 - now))
    ((left > 0)) || return
    local d=$((left / 86400)) h=$((left % 86400 / 3600)) m=$(((left % 3600 + 59) / 60))
    ((m == 60)) && { m=0; h=$((h + 1)); }
    ((h == 24)) && { h=0; d=$((d + 1)); }
    if ((d > 0)); then printf ' \033[90m%dd%dh\033[0m' "$d" "$h"
    elif ((h > 0)); then printf ' \033[90m%dh%02dm\033[0m' "$h" "$m"
    else printf ' \033[90m%dm\033[0m' "$m"; fi
}

user=$(whoami); user=${user##*\\}; user=${user##*+}; user=${user##*/}   # strip Windows DOMAIN\ / DOMAIN+
host=$(hostname -s 2>/dev/null || hostname)
printf '\033[01;32m%s@%s\033[00m:\033[01;34m%s\033[00m' "$user" "$host" "${cwd/#$HOME/\~}"

# One git call gives branch, upstream ahead/behind and dirty state.
if [[ -n $cwd ]] && git_status=$(git -C "$cwd" --no-optional-locks status --porcelain=v2 --branch 2>/dev/null); then
    branch= oid= ahead=0 behind=0 dirty=
    while IFS= read -r line; do
        case $line in
            '# branch.head '*) branch=${line#'# branch.head '} ;;
            '# branch.oid '*) oid=${line#'# branch.oid '} ;;
            '# branch.ab '*) read -r _ _ a b <<< "$line"; ahead=${a#+}; behind=${b#-} ;;
            '#'*) ;;
            *) dirty='*' ;;
        esac
    done <<< "$git_status"
    [[ $branch == '(detached)' ]] && branch=${oid:0:7}

    marks=$dirty
    ((ahead > 0)) && marks+="↑$ahead"
    ((behind > 0)) && marks+="↓$behind"

    if [[ $branch == master || $branch == main ]]; then
        printf ' \033[01;31m(⚠ %s%s)\033[0m' "$branch" "$marks"
    else
        printf ' \033[32m(%s\033[33m%s\033[32m)\033[0m' "$branch" "$marks"
    fi

    jira=$(grep -oE '[A-Z][A-Z0-9]+-[0-9]+' <<< "$branch" | head -n 1)
    [[ -n $jira ]] && printf ' \033[01;36m%s\033[0m' "$jira"
fi

[[ -n $model ]] && printf ' [%s]' "$model"
[[ -n $added || -n $removed ]] && printf ' \033[32m+%s\033[0m/\033[31m-%s\033[0m' "${added:-0}" "${removed:-0}"
printf '\n'

# Second line: context, 5-hour and weekly usage as bars.
[[ -z $used && -n $tokens && -n $size && $size -gt 0 ]] && used=$((tokens * 100 / size))
charts=()
if [[ -n $used ]]; then
    chart="ctx $(bar "$used")"
    [[ -n $tokens && -n $size ]] && chart+=" \033[90m($(human "$tokens")/$(human "$size"))\033[0m"
    charts+=("$chart")
fi
[[ -n $five ]] && charts+=("5h $(bar "$five")$(resets_in "$five_reset")")
[[ -n $week ]] && charts+=("wk $(bar "$week")$(resets_in "$week_reset")")
if ((${#charts[@]})); then
    line=${charts[0]}
    for chart in "${charts[@]:1}"; do line+="   $chart"; done
    printf '%b\n' "$line"
fi
