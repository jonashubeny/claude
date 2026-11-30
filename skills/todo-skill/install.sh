#!/bin/sh
# Instaluje skill todo pro Claude Code a CLI `vik`.
set -e
cd "$(dirname "$0")"
mkdir -p ~/.local/bin ~/.claude/skills/todo
install -m 755 bin/vik ~/.local/bin/vik
install -m 644 skill/SKILL.md ~/.claude/skills/todo/SKILL.md
echo "Hotovo: ~/.claude/skills/todo/SKILL.md a ~/.local/bin/vik"
