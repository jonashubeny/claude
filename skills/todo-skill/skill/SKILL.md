---
name: todo
description: Read and write Jonas's Vikunja todo server (todo.jonashubeny.dev) with the `vik` CLI — list tasks, add what needs doing, record progress, mark things done. Use when the user mentions their todo/úkoly/todo server, asks what's left to do, or when work should be tracked there.
---

# Todo server (Vikunja)

Jonas runs Vikunja at https://todo.jonashubeny.dev. The `vik` CLI (`~/.local/bin/vik`, Python stdlib only) wraps its REST API. The token lives in `~/.config/vikunja/token` (mode 600) — never print it.

## Commands

```
vik info                          # server version, whether a token is set
vik projects                      # project tree with ids
vik project-add "Title" [--parent ID|title] [--desc ...]
vik ls [project] [-a] [-s text] [-f 'priority >= 3']   # open tasks; -a includes done
vik show ID                       # description + comments
vik add PROJECT "Title" [--desc ...] [--due YYYY-MM-DD] [--prio 0-5] [--progress 0-100] [--labels a,b]
vik update ID [--title ...] [--desc ...] [--progress N] [--prio N] [--due DATE|none] [--project P] [--labels a,b] [--done|--undone]
vik done ID...   /  vik undone ID...
vik comment ID "text"             # progress note
vik rm ID...                      # delete — confirm with the user first
vik api METHOD /path ['{"json":...}']   # anything else (spec: /api/v1/docs.json)
```

Every command takes `--json` for raw output. `PROJECT` is an id or a (partial) title.

## How to use it

- Run `vik projects` first to pick the right project; don't guess ids. If no project fits, ask before creating one.
- Before adding a task, `vik ls -s "keyword"` to avoid duplicates.
- Track progress with `--progress` (percent) plus a short `vik comment` saying what changed and what's left; mark `vik done` only when the work is actually finished and verified.
- Descriptions are HTML in Vikunja's editor: plain text is fine, use `<p>`/`<ul><li>` for structure rather than Markdown.
- Deleting tasks or projects is irreversible — confirm first. Prefer `done` over `rm`.
- `vik update` does a read-merge-write because Vikunja's `POST /tasks/{id}` resets fields that are left out; do the same if you go through `vik api`.
- HTTP 401 means the token is missing/expired: ask Jonas to create a new one (Settings → API Tokens) and run `vik login`.
