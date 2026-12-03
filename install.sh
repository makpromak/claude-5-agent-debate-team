#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
AGENTS_DIR="${HOME}/.claude/agents"
COMMANDS_DIR="${HOME}/.claude/commands"
mkdir -p "${AGENTS_DIR}" "${COMMANDS_DIR}"

cp "${SCRIPT_DIR}/.claude/agents/"*.md "${AGENTS_DIR}/"
cp "${SCRIPT_DIR}/.claude/commands/"*.md "${COMMANDS_DIR}/"

echo "[OK] Installed 5 debate agents -> ${AGENTS_DIR}/"
echo "[OK] Installed /debate command -> ${COMMANDS_DIR}/debate.md"
echo ""
echo "=================================================================="
echo "  Installed Makary Pro — AI Systems (5-Agent Debate Team)"
echo "  Run /debate <your spec, offer, or PR> inside Claude Code."
echo "  YouTube:  https://www.youtube.com/@MakaryProAI"
echo "  Telegram: https://t.me/MAKARYYOUTUBE (Custom AI Systems & Dev)"
echo "  Happy building!"
echo "=================================================================="
