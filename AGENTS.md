# AGENTS.md — copilot-repo-whisperer

> For AI coding agents working on this repo.

## What This Repo Does

Shell script that analyzes any git repository and auto-generates:
- `.github/copilot-instructions.md` — Custom instructions for GitHub Copilot in VS Code
- `AGENTS.md` — Agent instructions following the openai/agents.md spec

## Stack

- Language: Bash (POSIX-compatible)
- No external dependencies

## Before Making Changes

1. Read `README.md` for full feature overview.
2. Test the script manually on a sample repo.
3. Ensure `set -euo pipefail` is preserved in all scripts.

## How to Build

```bash
# No build needed
chmod +x scripts/generate-instructions.sh scripts/batch-whisperer.sh
```

## How to Test

```bash
# Run on this repo itself
./scripts/generate-instructions.sh .

# Verify output
cat .github/copilot-instructions.md
cat AGENTS.md

# Run on a test directory
mkdir /tmp/test-repo && cd /tmp/test-repo && git init
touch main.py requirements.txt
./scripts/generate-instructions.sh /tmp/test-repo
```

## Rules for Agents

- **Never delete files** without confirmation.
- **Never push to main** — branch + PR only.
- Keep scripts POSIX-compatible (test on bash 3.x if possible).
- No new external dependencies — this tool must work with just bash + git.
- Update README.md when adding new detection capabilities.

## Key Files

- `scripts/generate-instructions.sh` — Main logic
- `scripts/batch-whisperer.sh` — Batch processing
- `examples/` — Sample output files for docs
