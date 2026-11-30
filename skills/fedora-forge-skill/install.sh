#!/bin/sh
# Instaluje skill fedora-forge pro Claude Code a CLI `fedforge`.
set -e
cd "$(dirname "$0")"
mkdir -p ~/.local/bin ~/.claude/skills/fedora-forge
install -m 755 bin/fedforge ~/.local/bin/fedforge
install -m 644 skill/SKILL.md ~/.claude/skills/fedora-forge/SKILL.md
echo "Hotovo: ~/.claude/skills/fedora-forge/SKILL.md a ~/.local/bin/fedforge"
