---
name: forgejo
description: Work with the ModulBit Forgejo instance (git.modulbit.eu) through the `forge` CLI — list and read issues/PRs across the modulBit and infra orgs, create issues, comment, edit labels/assignees, close, open and merge PRs. Use when the user mentions ModulBit, modulbit git/Forgejo, infra tickets, or an issue/PR on git.modulbit.eu.
---

# ModulBit Forgejo

Jonas co-runs the ModulBit project; its code and tickets live on Forgejo at https://git.modulbit.eu (orgs `modulBit` and `infra`, e.g. `infra/tickets` is the infra team's ticket tracker). The `forge` CLI (`~/.local/bin/forge`, Python stdlib only) wraps the API. The token lives in `~/.config/forgejo/token` (mode 600) — never print it. Public repos can be read without a token.

## Commands

`REPO` is `owner/name`, a bare repo name (`tickets` → `infra/tickets`), or `.` for the current directory's remote.

```
forge info                                # version + which user the token belongs to
forge repos [query]
forge issues [REPO] [--state open|closed|all] [-s text] [--labels a,b] [--mine] [-e]
forge prs    [REPO] [...same flags]
forge show REPO N                         # issue or PR, body + all comments
forge new REPO "Title" [--body TEXT|-] [--labels a,b] [--assignees u1,u2] [--milestone T] [--due YYYY-MM-DD]
forge edit REPO N [--title ..] [--body ..] [--assignees ..] [--milestone T|none] [--due D|none] [--add-labels a,b] [--rm-labels a,b]
forge comment REPO N "text"|-
forge close REPO N... [-m "comment"]   /  forge reopen REPO N...
forge labels [REPO]  /  forge milestones [REPO]
forge pr-new REPO "Title" --head branch [--base main] [--body ..]
forge merge REPO N [--method merge|squash|rebase] [--delete-branch]
forge notifications [-a]
forge api METHOD /path ['{"json":...}']   # anything else (spec: /swagger.v1.json)
```

Without `REPO`, `issues`/`prs` use the current directory's repo if it is on this Forgejo, otherwise list across every visible repo (`-e` forces that). Every command takes `--json`. Bodies and comments are Markdown; pass `-` to read long text from stdin (heredoc).

## How to use it

- This is a shared instance: other people (e.g. the co-maintainer) read it and get notified, and everything is posted under Jonas's account. Creating issues, commenting, closing, editing and merging are outward-facing — do them when Jonas asked for that action, and show him the text first when you are drafting on his behalf rather than relaying his words. Reading is always fine.
- Never merge a PR, delete anything, or change repo/org settings through `forge api` without an explicit request for that specific thing.
- Labels must already exist (`forge labels REPO`); the repos use scoped labels like `Kind/…`, `Priority/…`, `Points/…`, `Reviewed/…`, `Status/…`. Match the conventions of existing issues in that repo (e.g. `[area] Title` in `infra/tickets`).
- Write issues and comments in English unless the thread is in another language.
- Git itself (clone/push) goes over HTTPS with Jonas's stored git credentials; the `forge` token is only for the API.
- Personal todos live in Vikunja (see the `todo` skill; it has a `ModulBit` project). Forgejo issues are the team's source of truth — don't mirror them into Vikunja unless asked; a Vikunja task can link to the issue URL instead.
- HTTP 401/403 means the token is missing, expired or lacks a scope: ask Jonas to create one at User Settings → Applications and run `forge login`.
