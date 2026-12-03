---
name: prod-monthly-mariadb-restart
description: "Root crontab on proprod restarts MariaDB at 02:00 Central on the 1st; user chose to keep it, and the Nightwatch issues it causes are ignored"
metadata:
  node_type: memory
  type: project
  originSessionId: c343cbf2-02f0-47e8-85b3-c66b41d46ec2
  modified: 2026-11-17T13:21:37.281Z
---

Root's crontab on proprod runs `systemctl restart mariadb.service` at 02:00 Central on the 1st of every month. The database is down for about 15 seconds, so queue workers and the every-minute scheduled tasks log connection errors: ProxySQL "hostgroup 0" timeouts and "MySQL server has gone away" (Nightwatch #201, #202, #502).

On 2026-11-17 the user said to ignore it. The restart stays, and those Nightwatch issues are set to Ignored, not Resolved.

**Why:** A resolved issue reopens every month, and the user doesn't want the restart changed.
**How to apply:** If a DB connection error shows up on prod at 02:00 on the 1st, it's this restart. Don't investigate it or propose removing the restart.
