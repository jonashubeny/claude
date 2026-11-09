#!/bin/sh
# Instaluje kalendar skill pro Claude Code a CLI `kal`.
set -e
cd "$(dirname "$0")"
mkdir -p ~/.local/bin ~/.claude/skills/kalendar
install -m 755 bin/kal ~/.local/bin/kal
install -m 644 skill/SKILL.md ~/.claude/skills/kalendar/SKILL.md
echo "Hotovo: ~/.local/bin/kal a ~/.claude/skills/kalendar/SKILL.md"
case ":$PATH:" in *":$HOME/.local/bin:"*) ;; *) echo "POZOR: ~/.local/bin neni v PATH, pridej si ho." ;; esac
echo "Ted se prihlas:  kal login TVOJE_JMENO --url https://tvuj-nextcloud.cz"
