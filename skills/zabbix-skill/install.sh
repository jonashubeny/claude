#!/bin/sh
# Instaluje skill zabbix pro Claude Code a CLI `zbx`.
set -e
cd "$(dirname "$0")"
mkdir -p ~/.local/bin ~/.claude/skills/zabbix
install -m 755 bin/zbx ~/.local/bin/zbx
install -m 644 skill/SKILL.md ~/.claude/skills/zabbix/SKILL.md
echo "Hotovo: ~/.claude/skills/zabbix/SKILL.md a ~/.local/bin/zbx"
