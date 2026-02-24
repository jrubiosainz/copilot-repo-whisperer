# copilot-instructions.md — copilot-repo-whisperer itself

> This repo eats its own dog food.

## Project Overview

**Repository:** copilot-repo-whisperer
**Type:** Shell script tooling
**Languages:** Bash
**Purpose:** Auto-generate `.github/copilot-instructions.md` and `AGENTS.md` for any repo

## Repository Layout

```
scripts/
  generate-instructions.sh   → Main script, run this
  batch-whisperer.sh         → Run on multiple repos at once
examples/
  python-api-copilot-instructions.md
  nodejs-monorepo-AGENTS.md
README.md
.github/
  copilot-instructions.md    → This file
```

## Build & Run

```bash
# No build step needed — pure bash

# Make executable
chmod +x scripts/generate-instructions.sh scripts/batch-whisperer.sh

# Run on a repo
./scripts/generate-instructions.sh /path/to/repo

# Run on multiple repos
./scripts/batch-whisperer.sh /path/to/repo1 /path/to/repo2
```

## Testing

Manual testing — run the script on a sample repo and verify the output files are generated correctly.

```bash
# Test on this repo itself
./scripts/generate-instructions.sh .
cat .github/copilot-instructions.md
cat AGENTS.md
```

## Copilot Guidelines for This Repo

- This is a bash script — keep it POSIX-compatible where possible.
- `set -euo pipefail` is intentional — maintain it.
- No external dependencies (no Python, no Node, no API calls).
- Adding new detection logic: follow the pattern in `generate-instructions.sh` (detect → append to variable → write to output).
- Keep the README in sync with new features added to the script.
