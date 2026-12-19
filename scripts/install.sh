#!/usr/bin/env bash
# ai-sdlc kit installer for macOS and Linux.
# Usage: install.sh [--with-ui] [--skip-openspec] [--repo BintangDwitama/ai-sdlc-kit]
set -euo pipefail
REPO="BintangDwitama/ai-sdlc-kit"; WITH_UI=0; SKIP_OPENSPEC=0
while [ $# -gt 0 ]; do
  case "$1" in
    --with-ui) WITH_UI=1 ;;
    --skip-openspec) SKIP_OPENSPEC=1 ;;
    --repo) REPO="$2"; shift ;;
    *) echo "unknown option: $1" >&2; exit 2 ;;
  esac; shift
done
command -v claude >/dev/null || { echo "Claude Code CLI not found: https://claude.com/claude-code" >&2; exit 1; }
command -v node >/dev/null   || { echo "Node.js 22.20+ not found: https://nodejs.org" >&2; exit 1; }

echo "Adding the ai-sdlc marketplace from $REPO ..."
claude plugin marketplace add "$REPO"
echo "Installing ai-sdlc (also installs superpowers, Karpathy guidelines, diagram-design) ..."
claude plugin install ai-sdlc@ai-sdlc
if [ "$WITH_UI" = 1 ]; then
  claude plugin install impeccable@ai-sdlc
  claude plugin install frontend-design@claude-plugins-official
fi

NEED_OPENSPEC=0
if ! command -v openspec >/dev/null; then NEED_OPENSPEC=1
else
  V=$(openspec --version | sed 's/[^0-9.].*//')
  if [ "${V%%.*}" -lt 2 ]; then NEED_OPENSPEC=1; echo "OpenSpec $V found; the kit needs 2.x."; fi
fi
if [ "$SKIP_OPENSPEC" = 0 ] && [ "$NEED_OPENSPEC" = 1 ]; then
  echo "Installing the OpenSpec CLI (latest) ..."
  npm install -g @fission-ai/openspec@latest
  openspec config set telemetry.enabled false
  echo "OpenSpec usage stats turned off (openspec config set telemetry.enabled true to turn back on)."
fi
echo
echo "Done. Restart Claude Code, open your project and run:  /ai-sdlc:sdlc-setup"
