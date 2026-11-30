---
name: zabbix
description: Check ModulBit infrastructure monitoring in Zabbix (zabbix.modulbit.eu) through the `zbx` CLI — host availability, current problems, recent alert events, latest item values and history (CPU, memory, swap, disk), and acknowledging problems. Use when the user asks about server health, alerts, monitoring, Zabbix, or why a ModulBit host is misbehaving.
---

# ModulBit Zabbix

Zabbix 7.4 at https://zabbix.modulbit.eu monitors the ModulBit servers (group `modulBit Servers`: forgejo, modulbit-ansible, -authentik, -bastion, -gatus, -vaultwarden, -webserver01). The `zbx` CLI (`~/.local/bin/zbx`, Python stdlib only) wraps the JSON-RPC API. The token lives in `~/.config/zabbix/token` (mode 600) — never print it.

## Commands

`HOST` is a hostid, host name, or a unique part of one (`vault` → `modulbit-vaultwarden`).

```
zbx info                               # version, token's user and role
zbx hosts                              # availability + problem count per host
zbx problems [HOST] [--min-severity 0-5] [-a]   # current problems, worst first; first column is the eventid
zbx events [HOST] [--hours 24] [--limit 50]     # recent problem events incl. resolved, with duration
zbx show EVENTID                       # trigger expression, tags, acknowledgement history
zbx items HOST [search]                # latest values; search matches item name or key
zbx history HOST ITEM [--hours 6] [--rows 20]   # min/avg/max + recent samples of one item
zbx ack EVENTID... [-m "msg"] [--no-ack] [--close] [--severity 0-5] [--suppress|--unsuppress] [--unack]
zbx api METHOD ['{"json":"params"}']   # any API method, e.g. trigger.get
```

Every command takes `--json`. Severities: 0 not classified, 1 info, 2 warning, 3 average, 4 high, 5 disaster.

## How to use it

- Typical triage: `zbx problems` → `zbx show EVENTID` → `zbx items HOST <keyword>` / `zbx history HOST <key> --hours 24` → `zbx events HOST --hours 72` to see whether it is recurring.
- The token has Zabbix's plain "User role": it can read everything in its host groups and acknowledge/comment/close/suppress problems, but cannot change hosts, templates, triggers or maintenance. If a fix needs config changes, say so — that is done in the UI by an admin or through the `infra/ansible` repo.
- `zbx ack` is visible to the rest of the infra team under Jonas's name: do it only when he asks, and always pass `-m` saying why.
- Reading is always fine and cheap; when reporting, give host, problem, since-when and the actual value, not just the count.
- Infra tickets live in Forgejo (`infra/tickets`, see the `forgejo` skill); to act on a host, Jonas connects through `modulbit-bastion` (ssh config has `*.firefly.modulbit.eu` via ProxyJump).
- "Not authorized" / "Session terminated" means the token is expired or revoked: ask Jonas for a new one (User settings → API tokens) and run `zbx login`.
