# 🤫 copilot-repo-whisperer

> **Teach GitHub Copilot to understand your repo in 30 seconds.**

Auto-generates `.github/copilot-instructions.md` and `AGENTS.md` for any existing codebase — the two files GitHub Copilot now reads to understand your project, team conventions, and how to build/test your code.

---

## Why This Exists

GitHub Copilot's **Custom Instructions** went GA in VS Code 1.98 (Feb 2025), and **AGENTS.md** support was added to GitHub's Copilot coding agent shortly after. These two files let you tell Copilot:

- What your project does
- How to build and test it
- What conventions to follow
- What NOT to do

The problem: Nobody writes them. They're tedious to create from scratch, especially for existing repos with years of history.

**copilot-repo-whisperer** analyzes your repo and generates both files automatically.

---

## ✨ What It Generates

### `.github/copilot-instructions.md`
The file VS Code Copilot reads on every chat interaction. Contains:
- Project summary & language/framework detection
- Build, run, and test commands
- CI/CD workflows detected
- Team conventions and Copilot guidelines

### `AGENTS.md`
The file GitHub Copilot coding agent reads before making changes to your repo. Follows the [openai/agents.md](https://github.com/openai/agents.md) spec, now supported natively by GitHub Copilot. Contains:
- Architecture overview
- Step-by-step build instructions
- Rules agents must follow (never push to main, always run tests, etc.)
- Key files map

---

## 🚀 Quick Start

```bash
# Clone this tool
git clone https://github.com/jrubiosainz/copilot-repo-whisperer
cd copilot-repo-whisperer

# Make script executable
chmod +x scripts/generate-instructions.sh

# Run on your repo
./scripts/generate-instructions.sh /path/to/your/repo

# Or run on current directory
./scripts/generate-instructions.sh .
```

That's it. Two files appear. Commit them.

---

## 📦 Example Output

```bash
$ ./scripts/generate-instructions.sh ~/projects/my-api

[whisperer] Analyzing repo at: ~/projects/my-api
[✓] Generated: ~/projects/my-api/.github/copilot-instructions.md
[✓] Generated: ~/projects/my-api/AGENTS.md

  📄 ~/projects/my-api/.github/copilot-instructions.md
  📄 ~/projects/my-api/AGENTS.md

[!] Tip: Run 'git add .github/copilot-instructions.md AGENTS.md && git commit -m "chore: add Copilot custom instructions"'
```

Then in VS Code, open Copilot chat and ask something about your project — it'll immediately have context.

---

## 🗂️ Batch Mode

Have 10 repos to configure? No problem:

```bash
./scripts/batch-whisperer.sh ~/projects/repo1 ~/projects/repo2 ~/projects/repo3
```

Or pipe from a file:
```bash
cat my-repos.txt | xargs ./scripts/batch-whisperer.sh
```

---

## 🔍 What Gets Detected Automatically

| Thing | How |
|-------|-----|
| Languages | File extension scan (`.py`, `.ts`, `.go`, `.rs`, ...) |
| Frameworks | Presence of `package.json`, `Cargo.toml`, `go.mod`, `pyproject.toml` |
| Build commands | Inferred from tooling files |
| Test frameworks | File patterns (`*.test.ts`, `test_*.py`, `*_test.go`) |
| CI workflows | Scans `.github/workflows/` |
| README summary | First 20 lines of README.md |

---

## 📁 Example Files

Check the [`examples/`](./examples/) folder for generated output from real project types:

- [`python-api-copilot-instructions.md`](./examples/python-api-copilot-instructions.md) — FastAPI + PostgreSQL
- [`nodejs-monorepo-AGENTS.md`](./examples/nodejs-monorepo-AGENTS.md) — pnpm monorepo

---

## 🧩 Integration with GitHub Copilot Features

This tool is designed to work with:

| Feature | Status | What it enables |
|---------|--------|-----------------|
| **Custom Instructions** (`.github/copilot-instructions.md`) | ✅ GA in VS Code 1.98 | Copilot chat always has project context |
| **AGENTS.md** support | ✅ Supported by GitHub Copilot coding agent | Agents understand your conventions before editing |
| **Agent mode** (VS Code Insiders) | 🔄 Rolling out | Autonomous task completion with proper guardrails |
| **Copilot code review** | ✅ Uses custom instructions | Reviews respect your team conventions |

---

## 💡 Real-World Impact

Before custom instructions:
```
You: "Add a new endpoint for user profiles"
Copilot: *puts business logic in the route handler*
         *skips writing tests*
         *uses a different naming convention*
```

After `copilot-instructions.md` + `AGENTS.md`:
```
You: "Add a new endpoint for user profiles"
Copilot: *puts logic in services/, route in api/*
         *writes test in tests/unit/ automatically*
         *follows your naming conventions*
         *adds the Alembic migration*
```

---

## ⚙️ Requirements

- `bash` (macOS, Linux, WSL)
- `git` (for repo name detection)
- No API keys, no external dependencies

---

## 🛠️ Customization

The generated files are starting points. After generation:

1. **Review and edit** — add project-specific conventions, domain knowledge, things Copilot keeps getting wrong
2. **Iterate** — as your project evolves, regenerate and merge changes
3. **Share** — commit to your repo so the whole team benefits

---

## 📋 Related Resources

- [GitHub Docs: Custom Instructions](https://docs.github.com/en/copilot/how-tos/configure-custom-instructions/add-repository-instructions)
- [VS Code 1.98 Release Notes](https://code.visualstudio.com/updates/v1_98) — Custom Instructions GA + Agent mode
- [openai/agents.md spec](https://github.com/openai/agents.md) — The AGENTS.md standard GitHub Copilot now follows
- [GitHub Copilot coding agent](https://github.com/features/copilot) — The agent that reads your AGENTS.md

---

## 📜 License

MIT — do whatever you want with it.

---

*Built because I was tired of Copilot not knowing what my project does.*
*— [@jrubiosainz](https://github.com/jrubiosainz)*
