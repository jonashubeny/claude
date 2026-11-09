# kalendar – Nextcloud kalendář pro Claude Code

Skill pro [Claude Code](https://claude.com/claude-code) + malé CLI `kal` (jen Python 3.9+, žádné závislosti), přes které Claude čte a zapisuje události do kalendáře na Nextcloudu (CalDAV).

V Claude Code pak stačí napsat třeba „zapiš mi do kalendáře zubaře na příští úterý v 10“ nebo „co mám tenhle týden?“.

## Instalace

### 1. Stáhni repo a spusť instalaci

```sh
git clone https://github.com/jonashubeny/kalendar-skill.git
cd kalendar-skill
./install.sh
```

Skript nakopíruje:

| odkud | kam |
|---|---|
| `bin/kal` | `~/.local/bin/kal` |
| `skill/SKILL.md` | `~/.claude/skills/kalendar/SKILL.md` |

Pokud `~/.local/bin` nemáš v `PATH`, přidej si ho (např. `export PATH="$HOME/.local/bin:$PATH"` do `~/.bashrc` / `~/.zshrc`, ve fish `fish_add_path ~/.local/bin`).

Bez skriptu to jde i ručně:

```sh
mkdir -p ~/.local/bin ~/.claude/skills/kalendar
install -m 755 bin/kal ~/.local/bin/kal
install -m 644 skill/SKILL.md ~/.claude/skills/kalendar/SKILL.md
```

### 2. Přihlas se ke svému Nextcloudu

```sh
kal login TVOJE_UZIVATELSKE_JMENO --url https://tvuj-nextcloud.cz
```

Zeptá se na heslo. Doporučuju místo hlavního hesla **heslo aplikace**: Nextcloud → Nastavení → Zabezpečení → „Vytvořit nové heslo aplikace“. Údaje se uloží do `~/.config/kal/` (práva 600), do repa nic nejde.

### 3. Ověř, že to funguje

```sh
kal calendars          # seznam kalendářů
kal default personal   # (volitelně) kam se mají zapisovat nové události
kal ls                 # co je v příštích 14 dnech
```

### 4. Restartuj Claude Code

Skilly se načítají při startu, takže spusť `claude` znovu. V seznamu skillů (`/skills`) by se měl objevit `kalendar`; spustit ho jde i ručně přes `/kalendar`.

## Aktualizace

```sh
cd kalendar-skill && git pull && ./install.sh
```

## Poznámky

- Časy jsou natvrdo v pásmu Europe/Prague (`TZID` v `bin/kal`).
- `kal --help` a `kal PRIKAZ --help` vypíšou všechny volby; každý příkaz umí `--json`.
