---
name: kanban-prod-one-off-test-email
description: "Send a kanban_ordering report/email from production to one person: pipe a PHP bootstrap script over ssh as own user (config is cached, no sudo)"
metadata:
  node_type: memory
  type: reference
  originSessionId: ed1e7e05-5e2e-4bf5-b185-9dde9ff3e291
  modified: 2026-11-30T16:47:13.151Z
---

kanban_ordering production (`ssh app`, live release `/var/www/kanban`) caches config, so an env override can't
redirect `winstore:email-inventory`, and `sudo -u www-data` needs a password. What worked (EVOX-935, 2026-11-30): pipe a
PHP script on stdin, `ssh app 'cd /var/www/kanban && php8.5' <<'EOF'`, that requires `vendor/autoload.php` +
`bootstrap/app.php`, bootstraps the console kernel, and calls `Mail::to('<person>')->send(new WinstoreInventoryReport(...))`.
It runs as my login (travisgerry), reads the cached config fine, and sends through the SMTP relay. Keep it from writing
to shared storage (no Log calls) so www-data file permissions aren't disturbed. The user confirmed the email arrived.

`sudo -u www-data php8.5 artisan ...` on `app` works without a password (the user ran `config:cache` that way
over plain `ssh`, 2026-11-30), even though `sudo -n true` (root) fails, so www-data artisan steps such as
`config:cache` after a shared `.env` edit can be run directly once the user has OK'd the change.

Only after the user asks for a test send from production. Related: [[release-tag-naming]], [[smtp-relay-self-signed-starttls]].
