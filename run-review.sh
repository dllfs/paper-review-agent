#!/usr/bin/env bash
#
# run-review.sh — one-command structure review of a paper.
#
# Usage:
#   ./run-review.sh path/to/paper.pdf [output.md]
#
# Reviews a conference or journal-letter paper for the title-to-method
# structure mapping (see README.md) and writes the result to a markdown file.
#
# Requires the Claude Code CLI: https://docs.claude.com/claude-code
# The interactive method in README.md is the primary one; this script is a
# convenience wrapper around `claude -p` (headless mode).

set -euo pipefail

if [ "$#" -lt 1 ]; then
  echo "Usage: $0 path/to/paper.pdf [output.md]" >&2
  exit 1
fi

PAPER="$1"
OUT="${2:-review.md}"

if [ ! -f "$PAPER" ]; then
  echo "Error: file not found: $PAPER" >&2
  exit 1
fi

if ! command -v claude >/dev/null 2>&1; then
  echo "Error: Claude Code CLI not found. Install it from" >&2
  echo "       https://docs.claude.com/claude-code" >&2
  exit 1
fi

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
PAPER_DIR="$(cd "$(dirname "$PAPER")" && pwd)"

claude -p "Load the paper-structure-mapping skill and review the paper at \
'$PAPER' for the title-to-method structure mapping. Produce the concept-ledger \
table, the issue list ordered by severity, and the verdict, exactly as the \
skill specifies." \
  --add-dir "$REPO_DIR" \
  --add-dir "$PAPER_DIR" \
  > "$OUT"

echo "Review written to $OUT"
