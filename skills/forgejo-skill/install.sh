#!/bin/sh
# Instaluje skill forgejo pro Claude Code a CLI `forge`.
set -e
cd "$(dirname "$0")"
mkdir -p ~/.local/bin ~/.claude/skills/forgejo
install -m 755 bin/forge ~/.local/bin/forge
install -m 644 skill/SKILL.md ~/.claude/skills/forgejo/SKILL.md
echo "Hotovo: ~/.claude/skills/forgejo/SKILL.md a ~/.local/bin/forge"
