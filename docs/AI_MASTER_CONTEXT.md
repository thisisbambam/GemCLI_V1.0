# 🤖 GemCLI_V1.0 - Master AI Context

**Repository**: https://github.com/thisisbambam/GemCLI_V1.0
**Author**: @thisisbambam
**Purpose**: Symbiotic multi-AI development environment for Android/Termux

---

## 📋 Quick Overview

GemCLI_V1.0 integrates three AI assistants to work together:
- **Gemini CLI** - Research, planning, broad knowledge
- **GitHub Copilot CLI** - Shell/Git commands
- **Claude Code** - Deep code analysis, refactoring

**Symbiotic workflow**: Plan with Gemini → Execute with Copilot → Implement with Claude

---

## 🚀 Quick Reference

### Top 10 Git Commands
\`\`\`bash
git status                    # Check status
git add .                     # Stage all changes
git commit -m "message"       # Commit
git push                      # Push to remote
git pull                      # Pull latest
git checkout -b feature-name  # New branch
git log --oneline --graph     # View history
git reset --soft HEAD~1       # Undo last commit
git stash                     # Save changes temporarily
git merge branch-name         # Merge branch
\`\`\`

### Top 10 GitHub CLI Commands
\`\`\`bash
gh auth login                 # Authenticate
gh repo clone owner/repo      # Clone repo
gh repo create name --public  # Create repo
gh pr create                  # Create PR
gh pr list                    # List PRs
gh pr merge 42 --squash       # Merge PR
gh issue create               # Create issue
gh issue list                 # List issues
gh browse                     # Open in browser
gh workflow run               # Trigger workflow
\`\`\`

### AI CLI Usage
\`\`\`bash
# Gemini - Research & Planning
gemini ask "How does OAuth work?"
gem "Quick question"          # Alias
gex "Question with voice"     # Voice output

# Copilot - Shell/Git Commands
gh copilot suggest "find python files"
cop "compress logs"           # Alias
exp "tar -xzf file.tar.gz"    # Explain command

# Claude - Code Analysis
claude "Analyze this codebase"
claude "Review authentication code"
\`\`\`

---

## 🎯 Symbiotic Workflow Example

### Creating a Pull Request with All 3 AIs

1. **Plan with Gemini**
   \`\`\`bash
   gemini ask "Best approach for adding OAuth to Flask app?"
   \`\`\`

2. **Get Git commands from Copilot**
   \`\`\`bash
   gh copilot suggest -t git "create branch for auth feature"
   # Suggests: git checkout -b feature/oauth
   \`\`\`

3. **Implement with Claude**
   \`\`\`bash
   claude "Implement OAuth using Authlib in app.py"
   \`\`\`

4. **Commit with Copilot's help**
   \`\`\`bash
   gh copilot suggest -t git "write commit message for OAuth"
   # Suggests proper conventional commit format
   \`\`\`

5. **Create PR**
   \`\`\`bash
   gh pr create --title "Add OAuth authentication"
   \`\`\`

---

## 📚 Repository Structure

\`\`\`
GemCLI_V1.0/
├── docs/
│   ├── AGENTIC_CLI_BIBLE.md      # Complete guide (1,789 lines)
│   ├── QUICK_REFERENCE.md        # Quick commands (338 lines)
│   └── AI_CONTEXT_SHARING_GUIDE.md # This guide!
├── CLAUDE.md                     # Claude context (154 lines)
├── GEMINI.md                     # Gemini context (319 lines)
├── README.md                     # Overview (418 lines)
├── setup.sh                      # Automated installer
├── .env.example                  # API key template
└── .gitignore                    # Ignore patterns
\`\`\`

---

## 🔑 Key Concepts

### Symbiotic Agentic Development
Multiple AI agents working together, each contributing their strengths:
- **Research**: Gemini (broad knowledge, explanations)
- **Execution**: Copilot (precise commands, git expertise)
- **Implementation**: Claude (deep code understanding)

### The Trinity
The three AIs form a "trinity" of capabilities that complement each other.

### Termux Environment
Android terminal emulator that supports full Linux environment including:
- Python, Node.js, Git, GitHub CLI
- All three AI CLIs
- Full development toolchain

---

## ⚡ Emergency Commands

\`\`\`bash
# Undo last commit (keep changes)
git reset --soft HEAD~1

# Discard all local changes
git reset --hard HEAD && git clean -fd

# Restore from remote
git fetch origin && git reset --hard origin/master

# Fix wrong branch commit
git reset --soft HEAD~1
git stash
git checkout correct-branch
git stash pop
\`\`\`

---

## 🌟 Best Practices

### Commit Messages
\`\`\`
<type>(<scope>): <subject>

Types: feat, fix, docs, style, refactor, test, chore
Example: feat(auth): add OAuth 2.0 authentication
\`\`\`

### Daily Workflow
1. \`git pull\` - Update repo
2. \`git checkout -b feature/name\` - Create branch
3. Make changes
4. \`git add .\` - Stage
5. \`git commit -m "message"\` - Commit
6. \`git push -u origin feature/name\` - Push
7. \`gh pr create\` - Create PR

---

## 📖 Full Documentation Links

- **Complete Bible**: [AGENTIC_CLI_BIBLE.md](https://github.com/thisisbambam/GemCLI_V1.0/blob/master/docs/AGENTIC_CLI_BIBLE.md)
- **Quick Reference**: [QUICK_REFERENCE.md](https://github.com/thisisbambam/GemCLI_V1.0/blob/master/docs/QUICK_REFERENCE.md)
- **README**: [README.md](https://github.com/thisisbambam/GemCLI_V1.0/blob/master/README.md)
- **Sharing Guide**: [AI_CONTEXT_SHARING_GUIDE.md](https://github.com/thisisbambam/GemCLI_V1.0/blob/master/docs/AI_CONTEXT_SHARING_GUIDE.md)

---

## 💡 Common Use Cases

### Code Review
\`\`\`bash
claude "Review the authentication code for security issues"
\`\`\`

### Learning
\`\`\`bash
gemini ask "Explain git rebase vs merge with examples"
gh copilot explain "git rebase -i HEAD~3"
\`\`\`

### Quick Commands
\`\`\`bash
cop "find all files modified in last 24 hours"
cop "compress directory to tar.gz"
\`\`\`

### Project Analysis
\`\`\`bash
gemini ask "Best practices for Python project structure?"
claude "Analyze this project's architecture"
\`\`\`

---

## 🎓 Learning Resources

- **Git Docs**: https://git-scm.com/doc
- **GitHub CLI**: https://cli.github.com/manual
- **Termux Wiki**: https://wiki.termux.com
- **Gemini API**: https://ai.google.dev/docs
- **Claude API**: https://docs.anthropic.com

---

## ✅ Setup Checklist

- [ ] Install Termux on Android
- [ ] Run \`setup.sh\` script
- [ ] Configure API keys in \`.env\`
- [ ] Test all three AI CLIs
- [ ] Read QUICK_REFERENCE.md
- [ ] Bookmark this repository
- [ ] Create Claude Project (web)
- [ ] Upload docs to Gemini (web)

---

**This is a condensed version. For complete details, see the full documentation in the repository.**

**Total Documentation**: 3,018 lines across all files

---

**Last Updated**: 2026-01-10
