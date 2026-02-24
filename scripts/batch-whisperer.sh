#!/usr/bin/env bash
# batch-whisperer: Run copilot-repo-whisperer on multiple repos at once
# Usage: ./scripts/batch-whisperer.sh repo1 repo2 repo3 ...
# Or: cat repos.txt | xargs ./scripts/batch-whisperer.sh

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WHISPERER="$SCRIPT_DIR/generate-instructions.sh"

if [ $# -eq 0 ]; then
  echo "Usage: $0 <repo-path> [repo-path2] ..."
  exit 1
fi

echo "🤫 Batch Copilot Repo Whisperer"
echo "Processing ${#@} repos..."
echo ""

SUCCESS=0
FAIL=0

for REPO in "$@"; do
  echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
  echo "📁 $REPO"
  if [ -d "$REPO" ]; then
    bash "$WHISPERER" "$REPO" && SUCCESS=$((SUCCESS+1)) || FAIL=$((FAIL+1))
  else
    echo "⚠️  Not a directory, skipping: $REPO"
    FAIL=$((FAIL+1))
  fi
  echo ""
done

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "Done: ✓ $SUCCESS succeeded, ✗ $FAIL failed"
