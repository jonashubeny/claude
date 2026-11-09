---
name: kalendar
description: Read and write the user's Nextcloud calendar (CalDAV) with the `kal` CLI — add meetings and appointments, see what's planned, move or delete events. Use when the user mentions their calendar/kalendář, wants something written or scheduled (zapiš do kalendáře, schůzka, termín, připomeň mi v den X), or asks what they have planned or whether they're free.
---

# Calendar (Nextcloud CalDAV)

The user's calendar lives on their Nextcloud. The `kal` CLI (`~/.local/bin/kal`, Python stdlib only) talks CalDAV to `<server>/remote.php/dav`. Server URL and credentials live in `~/.config/kal/` (mode 600) — never print them. `kal info` shows the server and whether credentials are set.

## Commands

```
kal login USER --url https://cloud.example.com   # first-time setup; password from prompt (user runs it themselves)
kal info                            # URL, whether credentials are set, default calendar
kal calendars                       # calendars with ids
kal default CALENDAR                # calendar new events go to
kal ls [--from DATE] [--to DATE] [--days N] [-c CAL] [-s text]   # next 14 days by default; recurring events expanded
kal show ID                         # details, repeat rule, description
kal add "Title" --start "YYYY-MM-DD HH:MM" [--end ...|--minutes N] [--location ...] [--desc ...]
        [--alarm MIN] [--repeat daily|weekly|monthly|yearly|RRULE] [--count N] [--until DATE] [-c CAL]
kal update ID [--title ...] [--start ...] [--end ...|--minutes N] [--location ...] [--desc ...]
        [--alarm MIN|-1] [--repeat ...|none] [--count N] [--until DATE]
kal rm ID...                        # delete — confirm with the user first
```

Every command takes `--json`. `ID` is the 8-character id printed by `kal ls`, or a full UID.

## How to use it

- If `kal` says there's no URL or no credentials, ask the user to run `! kal login THEIR_USERNAME --url https://their-nextcloud` (the password prompt must be typed by them, never by you). A Nextcloud app password (Settings → Security) works too.
- Turn relative dates (zítra, příští úterý) into absolute `YYYY-MM-DD` from today's date, and tell the user the actual date and time you wrote, so a misread is visible.
- `--start` without a time makes an all-day event; `--end` is then the last day, inclusive. Without `--end`/`--minutes`, a timed event lasts one hour.
- All times are Europe/Prague.
- Before adding, run `kal ls --from DATE --to DATE` for that day: skip duplicates, and mention overlaps with other events. Overlaps don't block adding if the user asked for that time.
- If the request has no time or no date, ask rather than guess. A title and a date alone is an all-day event only when that's clearly what was meant.
- Write titles and descriptions in the language the user used.
- New events go to the default calendar (`kal info`; set with `kal default`). Without one, `kal` uses the only writable calendar, or the one with id `personal`. Calendars are matched by id first, then display name — check `kal calendars` if names look alike. `contact_birthdays` is read-only.
- `update` and `rm` on a recurring event affect the whole series. Editing a single occurrence isn't supported: say so instead of changing the series.
- Deleted events go to Nextcloud's trash bin, but still confirm before `rm`, and for changes to events `kal` didn't create at the user's request.
- "HTTP 401" means the password changed: ask the user to run `! kal login USER`.
