# ⚡ Quick Reference - Agentic CLI Cheatsheet

**One-page reference for daily tasks**

---

## 🔧 Top 10 Git Commands

```bash
# 1. Check status
git status

# 2. Stage all changes
git add .

# 3. Commit with message
git commit -m "feat: add new feature"

# 4. Push to remote
git push

# 5. Pull latest changes
git pull

# 6. Create and switch to new branch
git checkout -b feature-name

# 7. View commit history
git log --oneline --graph

# 8. Undo last commit (keep changes)
git reset --soft HEAD~1

# 9. Discard all local changes
git reset --hard HEAD

# 10. Temporarily save changes
git stash
```

---

## 🐙 Top 10 GitHub CLI Commands

```bash
# 1. Authenticate
gh auth login

# 2. Clone repository
gh repo clone thisisbambam/GemCLI_V1.0

# 3. Create repository
gh repo create my-project --public

# 4. Create pull request
gh pr create --title "Add feature" --body "Description"

# 5. List pull requests
gh pr list

# 6. View PR in browser
gh pr view 42 --web

# 7. Merge pull request
gh pr merge 42 --squash

# 8. Create issue
gh issue create --title "Bug report" --body "Details"

# 9. List issues
gh issue list

# 10. View repository in browser
gh browse
```

---

## 🤖 AI CLI Quick Usage

### Gemini CLI (Research & Broad Knowledge)

```bash
# Ask a question
gemini ask "How does OAuth work?"

# Load context from file
gemini /load ~/GEMINI.md

# Use specific model
gemini ask --model gemini-3.0-pro "Explain async/await"
```

### Claude Code (Deep Code Analysis)

```bash
# Start interactive session
claude

# In session:
> analyze the code in src/
> refactor this function
> generate tests for User class
```

### GitHub Copilot CLI (Shell/Git Commands)

```bash
# Suggest shell command
gh copilot suggest "find all python files modified today"

# Suggest git command
gh copilot suggest -t git "undo last 3 commits"

# Explain command
gh copilot explain "tar -xzf file.tar.gz"
```

---

## 🚨 Emergency Recovery Commands

```bash
# Undo last commit (keep changes)
git reset --soft HEAD~1

# Undo last commit (discard changes)
git reset --hard HEAD~1

# Restore deleted file
git checkout HEAD -- filename.txt

# Discard all local changes
git reset --hard HEAD && git clean -fd

# Restore from remote (nuclear option)
git fetch origin && git reset --hard origin/main

# Recover from merge conflict
git merge --abort  # Cancel merge
# or
git status         # See conflicts
# (edit files, resolve conflicts)
git add .
git commit

# Accidentally committed to wrong branch
git reset --soft HEAD~1
git stash
git checkout correct-branch
git stash pop
git add .
git commit -m "Your message"
```

---

## 📁 Termux Essentials

```bash
# Update packages
pkg update && pkg upgrade

# Install package
pkg install git

# Setup storage access
termux-setup-storage

# Edit file
nano filename.txt

# Make script executable
chmod +x script.sh

# Run script
./script.sh

# Check running processes
ps aux | grep python

# Kill process
pkill python
```

---

## 🔑 API Key Setup

```bash
# Create .env file
cat << EOF > .env
GEMINI_API_KEY=your_key_here
ANTHROPIC_API_KEY=your_key_here
EOF

# Protect it
chmod 600 .env

# Add to .gitignore
echo ".env" >> .gitignore

# Load in session
source .env

# Or export permanently
echo 'export GEMINI_API_KEY="your_key"' >> ~/.bashrc
source ~/.bashrc
```

---

## 🔄 Daily Workflow

```bash
# Morning: Update repo
git pull

# Create feature branch
git checkout -b feature/new-thing

# Work on changes...
# (edit files)

# Check what changed
git status
git diff

# Commit changes
git add .
git commit -m "feat: add new thing"

# Push and create PR
git push -u origin feature/new-thing
gh pr create --title "Add new thing" --body "Description"

# After PR merged
git checkout main
git pull
git branch -d feature/new-thing
```

---

## 🎯 Which AI to Use?

| Task | Use |
|------|-----|
| "How does X work?" | **Gemini** |
| "What's the git command for...?" | **Copilot** |
| "Review my code" | **Claude** |
| "Explain this concept" | **Gemini** |
| "Find files modified today" | **Copilot** |
| "Refactor this function" | **Claude** |
| "Research best practices" | **Gemini** |
| "Generate shell alias" | **Copilot** |
| "Analyze project structure" | **Claude** |

---

## 🛠️ Useful Aliases

Add to `~/.bashrc`:

```bash
# Git shortcuts
alias gs='git status'
alias ga='git add'
alias gc='git commit'
alias gp='git push'
alias gl='git pull'
alias glog='git log --oneline --graph --decorate'

# Navigation
alias ..='cd ..'
alias ...='cd ../..'
alias ll='ls -lh'
alias la='ls -lha'

# AI shortcuts
alias cop="gh copilot suggest"
alias exp="gh copilot explain"
alias gem="gemini ask"

# Reload bashrc
alias reload='source ~/.bashrc'
```

---

## 📦 Building APK (Python/Kivy)

```bash
# Install buildozer
pip install buildozer

# Initialize (creates buildozer.spec)
buildozer init

# Edit buildozer.spec (set app name, version, etc.)
nano buildozer.spec

# Build debug APK
buildozer -v android debug

# Output: bin/yourapp-0.1-debug.apk
```

---

## 🔗 Quick Links

- **Gemini API Key**: [ai.google.dev](https://ai.google.dev)
- **Claude API Key**: [console.anthropic.com](https://console.anthropic.com)
- **GitHub Tokens**: [github.com/settings/tokens](https://github.com/settings/tokens)
- **Git Docs**: [git-scm.com/doc](https://git-scm.com/doc)
- **GitHub CLI Docs**: [cli.github.com/manual](https://cli.github.com/manual)

---

## 💡 Pro Tips

1. **Always** `git pull` before starting work
2. **Never** commit `.env` files with API keys
3. **Use** descriptive commit messages (not "fix stuff")
4. **Create** branches for features (don't work on `main`)
5. **Review** code with Claude before merging
6. **Backup** important files (`git push` often)
7. **Stash** changes when switching branches (`git stash`)
8. **Test** changes locally before pushing

---

**For full details, see [AGENTIC_CLI_BIBLE.md](./AGENTIC_CLI_BIBLE.md)**

---

**Last Updated:** 2026-01-10 | **Author:** @thisisbambam
