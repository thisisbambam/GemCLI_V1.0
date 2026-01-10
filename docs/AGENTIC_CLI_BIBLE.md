# 🤖 Agentic CLI Bible: Complete Developer Guide

**For Hobbyist Developers with AI/NLP Ambitions**
**Optimized for Android/Termux • GitHub: @thisisbambam**

---

## Table of Contents

1. [Philosophy: Symbiotic Agentic Autonomy](#1-philosophy-symbiotic-agentic-autonomy)
2. [Git Fundamentals](#2-git-fundamentals)
3. [GitHub Essentials](#3-github-essentials)
4. [GitHub Mobile App](#4-github-mobile-app)
5. [GitHub Copilot (App & CLI)](#5-github-copilot-app--cli)
6. [Termux Setup & Commands](#6-termux-setup--commands)
7. [AI CLI Tools](#7-ai-cli-tools)
8. [Pull Requests & Symbiotic Workflow](#8-pull-requests--symbiotic-workflow)
9. [API Integration](#9-api-integration)
10. [Building APKs](#10-building-apks)
11. [Best Practices & Cheatsheets](#11-best-practices--cheatsheets)
12. [Resources](#12-resources)

---

## 1. Philosophy: Symbiotic Agentic Autonomy

### What is "Symbiotic Agentic"?

**Symbiotic Agentic** development means multiple AI assistants working together with you in harmony, each contributing their unique strengths to achieve a common goal.

```
┌─────────────────────────────────────────────────────────────┐
│                    SYMBIOTIC WORKFLOW                        │
│                                                              │
│  ┌──────┐                                                   │
│  │ USER │ ──┐                                               │
│  └──────┘   │                                               │
│             ▼                                               │
│      ┌─────────────┐                                        │
│      │  Question   │                                        │
│      │  or Task    │                                        │
│      └──────┬──────┘                                        │
│             │                                               │
│      ┌──────┴──────┬──────────┬──────────┐                 │
│      ▼             ▼          ▼          ▼                 │
│  ┌────────┐  ┌─────────┐ ┌────────┐ ┌────────┐            │
│  │ Gemini │  │ Copilot │ │ Claude │ │ Local  │            │
│  │  CLI   │  │   CLI   │ │  Code  │ │ Tools  │            │
│  └────┬───┘  └────┬────┘ └───┬────┘ └───┬────┘            │
│       │           │          │          │                  │
│       └───────┬───┴──────────┴──────────┘                  │
│               ▼                                             │
│        ┌─────────────┐                                      │
│        │  REPOSITORY │                                      │
│        │   (GitHub)  │                                      │
│        └─────────────┘                                      │
└─────────────────────────────────────────────────────────────┘
```

### AI Strengths Matrix

| AI Assistant | Best For | Strengths | Limitations |
|-------------|----------|-----------|-------------|
| **Gemini CLI** | Research, planning, broad questions | • Wide knowledge base<br>• Creative problem-solving<br>• Explaining complex concepts<br>• Drafting documentation | • No direct code execution<br>• Less specialized in shell commands |
| **GitHub Copilot CLI** | Shell commands, Git operations | • Excellent at git/gh commands<br>• Terminal command suggestions<br>• Quick explanations<br>• GitHub-native integration | • Limited context about project specifics<br>• Best for command-line tasks |
| **Claude Code** | Deep code analysis, refactoring | • Deep code understanding<br>• Full file editing capabilities<br>• Context-aware suggestions<br>• Multi-file refactoring | • Requires more setup<br>• Better for longer sessions |

### The Symbiotic Advantage

Instead of relying on one AI, leverage all three:

1. **Plan** with Gemini (broad strategy, research)
2. **Execute** shell/git commands with Copilot (quick, accurate)
3. **Implement** code changes with Claude (deep context, refactoring)
4. **Commit** with Copilot's help (perfect commit messages)

---

## 2. Git Fundamentals

### What is Git?

**Git** is a distributed version control system that tracks changes in your code over time. Think of it as a time machine for your project.

#### Core Concepts Flow

```
┌──────────────────┐       ┌──────────────────┐       ┌──────────────────┐       ┌──────────────────┐
│     WORKING      │       │     STAGING      │       │   LOCAL REPO     │       │   REMOTE REPO    │
│    DIRECTORY     │──────▶│      AREA        │──────▶│    (.git/)       │──────▶│    (GitHub)      │
│                  │  add  │                  │ commit│                  │  push │                  │
│  Your files      │       │  Files ready     │       │  Committed       │       │  Shared with     │
│  you're editing  │       │  to commit       │       │  snapshots       │       │  team/world      │
│                  │◀──────│                  │◀──────│                  │◀──────│                  │
│                  │restore│                  │ reset │                  │  pull │                  │
└──────────────────┘       └──────────────────┘       └──────────────────┘       └──────────────────┘
```

---

### Essential Git Commands

#### 1. Setup & Configuration

```bash
# Set your identity (REQUIRED - do this first!)
git config --global user.name "thisisbambam"
git config --global user.email "your-email@example.com"

# Check your config
git config --list

# Set default branch name to 'main'
git config --global init.defaultBranch main

# Store credentials (avoid repeated login)
git config --global credential.helper store
```

#### 2. Repository Basics

```bash
# Initialize a new Git repository in current directory
git init

# Clone an existing repository from GitHub
git clone https://github.com/thisisbambam/GemCLI_V1.0.git

# Check status of your working directory
# (shows modified files, staged files, current branch)
git status

# View commit history
git log

# View compact log (one line per commit)
git log --oneline

# View log with graph visualization
git log --oneline --graph --decorate --all
```

#### 3. Daily Workflow

```bash
# Add specific file to staging area
git add filename.txt

# Add all modified files to staging
git add .

# Commit staged changes with a message
git commit -m "Add new feature: user authentication"

# Add and commit in one command (only for tracked files)
git commit -am "Fix typo in README"

# Push commits to remote repository (GitHub)
git push

# Push to specific branch
git push origin main

# Pull latest changes from remote
git pull

# Pull from specific branch
git pull origin main
```

#### 4. Branching

Branches let you work on features without affecting the main codebase.

```bash
# List all branches (* shows current branch)
git branch

# Create a new branch
git branch feature-new-ui

# Switch to a branch
git checkout feature-new-ui

# Create and switch to new branch in one command
git checkout -b feature-new-ui

# Modern alternative (Git 2.23+)
git switch feature-new-ui
git switch -c feature-new-ui  # Create and switch

# Merge a branch into current branch
git merge feature-new-ui

# Delete a branch (after merging)
git branch -d feature-new-ui

# Force delete a branch (even if not merged)
git branch -D feature-new-ui
```

#### 5. Fixing Mistakes

```bash
# Discard changes in working directory (restore from last commit)
git checkout -- filename.txt

# Unstage a file (remove from staging area)
git reset HEAD filename.txt

# Amend the last commit (add forgotten files or fix message)
git commit --amend -m "Updated commit message"

# Temporarily save changes without committing
git stash

# List all stashes
git stash list

# Apply most recent stash
git stash pop

# Apply specific stash
git stash apply stash@{0}

# Undo last commit but keep changes in working directory
git reset --soft HEAD~1

# Undo last commit and discard changes (DANGEROUS!)
git reset --hard HEAD~1
```

---

### Git Best Practices

| ✅ DO | ❌ DON'T |
|-------|----------|
| Commit frequently with clear messages | Wait days before committing |
| Use branches for features/fixes | Work directly on `main` |
| Pull before you push | Force push (`git push -f`) |
| Review changes before committing (`git diff`) | Commit without checking what changed |
| Write descriptive commit messages | Use vague messages like "fix stuff" |
| Keep commits focused (one feature/fix) | Mix multiple unrelated changes |
| Use `.gitignore` for build files, secrets | Commit `node_modules/`, API keys |

---

## 3. GitHub Essentials

### Git vs GitHub

| Git | GitHub |
|-----|--------|
| Version control system (software) | Web platform for hosting Git repos |
| Works locally on your computer | Cloud-based service |
| Command-line tool | Web interface + CLI (`gh`) |
| Free and open-source | Free tier + paid plans |

**GitHub = Git + collaboration + CI/CD + issues + PRs + more**

---

### GitHub CLI (`gh`) - Complete Reference

The `gh` CLI brings GitHub to your terminal. It's essential for Termux workflows.

#### Installation & Authentication

```bash
# Install GitHub CLI (Termux)
pkg install gh

# Login to GitHub (opens browser or uses token)
gh auth login

# Check authentication status
gh auth status

# Refresh authentication token
gh auth refresh

# Logout
gh auth logout
```

---

#### Repository Management

```bash
# Create a new repository on GitHub
gh repo create my-awesome-project --public --description "My project"

# Create private repository
gh repo create my-secret-project --private

# Clone a repository
gh repo clone thisisbambam/GemCLI_V1.0

# View repository in browser
gh repo view

# View specific repository
gh repo view thisisbambam/GemCLI_V1.0

# View repository in browser
gh repo view --web

# List your repositories
gh repo list

# List someone else's repositories
gh repo list thisisbambam

# Fork a repository
gh repo fork cool-project/repo

# Fork and clone in one command
gh repo fork cool-project/repo --clone
```

---

#### Pull Requests

```bash
# Create a pull request (from current branch)
gh pr create --title "Add new feature" --body "Description of changes"

# Create PR interactively (asks for title, body, etc.)
gh pr create

# Create draft PR
gh pr create --draft

# List pull requests
gh pr list

# List only open PRs
gh pr list --state open

# List PRs by author
gh pr list --author thisisbambam

# View specific PR
gh pr view 42

# View PR in browser
gh pr view 42 --web

# Checkout a PR locally
gh pr checkout 42

# Review PR with comments
gh pr review 42 --approve
gh pr review 42 --request-changes
gh pr review 42 --comment

# Merge a PR
gh pr merge 42

# Merge with squash
gh pr merge 42 --squash

# Merge with rebase
gh pr merge 42 --rebase

# Close a PR without merging
gh pr close 42

# Reopen a closed PR
gh pr reopen 42

# Check PR status (CI checks, reviews)
gh pr status
```

---

#### Issues

```bash
# Create an issue
gh issue create --title "Bug: App crashes on startup" --body "Steps to reproduce..."

# Create issue interactively
gh issue create

# List issues
gh issue list

# List only open issues
gh issue list --state open

# View specific issue
gh issue view 123

# View issue in browser
gh issue view 123 --web

# Close an issue
gh issue close 123

# Reopen an issue
gh issue reopen 123

# Add comment to issue
gh issue comment 123 --body "I'm working on this"
```

---

#### GitHub Actions & Workflows

```bash
# List workflows in repository
gh workflow list

# View specific workflow
gh workflow view ci.yml

# Manually trigger a workflow
gh workflow run ci.yml

# List workflow runs
gh run list

# View specific run
gh run view 123456789

# Watch run in real-time
gh run watch 123456789

# Download artifacts from run
gh run download 123456789

# Re-run a failed run
gh run rerun 123456789
```

---

#### Advanced `gh` Commands

```bash
# Create gist from file
gh gist create myfile.txt

# List your gists
gh gist list

# Search repositories
gh search repos "go game AI" --language=python

# Search issues
gh search issues "bug" --repo=thisisbambam/GemCLI_V1.0

# View GitHub notifications
gh notify

# Open repository in browser
gh browse

# Open specific file in browser
gh browse README.md
```

---

## 4. GitHub Mobile App

The GitHub Mobile app is a powerful companion for your Termux workflow. You can manage repos, review PRs, and respond to issues from your phone.

### Features & Pro Tips

| Feature | What It Does | Pro Tip |
|---------|-------------|---------|
| **Dashboard** | View activity feed, notifications | Swipe to dismiss notifications |
| **Repositories** | Browse files, view commits | Pin favorite repos for quick access |
| **Pull Requests** | Review code, approve, merge | Use "Files changed" tab for line-by-line review |
| **Issues** | Create, comment, close issues | Use templates for bug reports |
| **Notifications** | Real-time alerts for mentions, PRs | Enable push notifications for important repos |
| **Actions** | View workflow runs, logs | Re-run failed jobs directly from app |
| **Code Review** | Comment on specific lines | Use suggested changes for quick fixes |
| **Dark Mode** | Saves battery, easier on eyes | Follows system settings |

### Mobile + Termux Workflow

```
┌─────────────────────────────────────────────────────┐
│                MOBILE + TERMUX FLOW                  │
│                                                      │
│  Phone (GitHub App)              Phone (Termux)     │
│  ┌──────────────┐               ┌──────────────┐   │
│  │ 1. Browse PR │               │ 3. Make      │   │
│  │    on GitHub │──────────────▶│    Changes   │   │
│  │    Mobile    │  Checkout     │    in Termux │   │
│  └──────────────┘  locally      └──────────────┘   │
│         │                               │           │
│         │                               │           │
│         ▼                               ▼           │
│  ┌──────────────┐               ┌──────────────┐   │
│  │ 2. Leave     │               │ 4. Push      │   │
│  │    Review    │◀──────────────│    Commit    │   │
│  │    Comments  │  Notify       │              │   │
│  └──────────────┘  via app      └──────────────┘   │
│                                                     │
└─────────────────────────────────────────────────────┘
```

**Example Workflow:**
1. Get notification on GitHub Mobile about new PR
2. Review code in mobile app, leave comments
3. Switch to Termux, checkout PR locally: `gh pr checkout 42`
4. Make changes, test, commit
5. Push changes
6. Merge PR from mobile app

---

## 5. GitHub Copilot (App & CLI)

### Copilot in GitHub Mobile App

GitHub Copilot is now available directly in the mobile app (if you have Copilot subscription).

**Features:**
- Ask coding questions directly in chat
- Get explanations for code snippets
- Generate code suggestions
- Summarize pull requests
- Explain diffs

**Usage in App:**
1. Tap the Copilot icon (✨) in bottom nav
2. Type your question or paste code
3. Get instant AI-powered answers

---

### GitHub Copilot CLI

The Copilot CLI suggests shell commands based on natural language descriptions.

#### Installation

```bash
# Install Copilot CLI extension for gh
gh extension install github/gh-copilot

# Verify installation
gh copilot --version
```

#### Core Commands

```bash
# Suggest a shell command
gh copilot suggest "find all python files modified today"

# Suggest git command
gh copilot suggest -t git "undo last commit but keep changes"

# Suggest gh command
gh copilot suggest -t gh "create pull request with title and body"

# Explain a command
gh copilot explain "tar -xzf archive.tar.gz"

# Explain complex pipeline
gh copilot explain "ps aux | grep python | awk '{print \$2}' | xargs kill"
```

#### Shell Aliases for Speed

Add these to your `~/.bashrc`:

```bash
# Quick Copilot suggest
alias cop="gh copilot suggest"
alias copgit="gh copilot suggest -t git"
alias copgh="gh copilot suggest -t gh"

# Quick Copilot explain
alias exp="gh copilot explain"

# Example usage:
# cop "list all running processes sorted by memory"
# copgit "squash last 3 commits"
# exp "find . -name '*.py' -exec grep 'import' {} \;"
```

#### Interactive Mode

Copilot CLI offers interactive suggestions:

```bash
$ gh copilot suggest "compress a directory"
? Select a command to run:
  ▸ tar -czf archive.tar.gz directory/
    zip -r archive.zip directory/
    7z a archive.7z directory/

# Use arrow keys to select, press Enter to copy or execute
```

---

### Copilot Best Practices

| ✅ DO | ❌ DON'T |
|-------|----------|
| Be specific in descriptions | Use vague requests like "do stuff" |
| Use `-t git` or `-t gh` for better suggestions | Mix command types (git + shell) |
| Use `explain` for learning | Blindly copy commands without understanding |
| Review suggested commands before running | Execute commands without reading |
| Combine with Gemini for complex workflows | Rely solely on Copilot for strategy |

---

## 6. Termux Setup & Commands

### Initial Setup

Complete setup script for a fresh Termux install:

```bash
#!/data/data/com.termux/files/usr/bin/bash

# Update packages
pkg update && pkg upgrade -y

# Install essential tools
pkg install -y git curl wget nodejs python gh

# Setup storage access (allows access to phone's files)
termux-setup-storage

# Configure Git
git config --global user.name "thisisbambam"
git config --global user.email "your-email@example.com"
git config --global init.defaultBranch main

# Authenticate with GitHub
gh auth login

# Install AI CLIs
npm install -g @google/gemini-cli @anthropic-ai/claude-code

# Install GitHub Copilot CLI
gh extension install github/gh-copilot

# Create useful directories
mkdir -p ~/projects ~/bin ~/tmp

# Add ~/bin to PATH in .bashrc
echo 'export PATH="$HOME/bin:$PATH"' >> ~/.bashrc

# Source updated bashrc
source ~/.bashrc

echo "✅ Termux setup complete!"
```

---

### Termux Directory Structure

```
/data/data/com.termux/files/
│
├── home/                    # Your home directory (~)
│   ├── .bashrc              # Shell configuration
│   ├── .config/             # App configs
│   ├── projects/            # Your projects (recommended)
│   │   ├── GemCLI_V1.0/
│   │   └── my-app/
│   ├── bin/                 # Custom scripts
│   ├── storage/             # Link to phone storage (after termux-setup-storage)
│   │   ├── downloads/
│   │   ├── dcim/
│   │   └── shared/
│   └── tmp/                 # Temporary files
│
└── usr/                     # System files (don't modify)
    ├── bin/                 # System binaries
    ├── lib/                 # Libraries
    └── etc/                 # System configs
```

---

### Essential Termux Commands

#### File Operations

```bash
# List files
ls                    # Simple list
ls -lh                # Long format with human-readable sizes
ls -lha               # Include hidden files
ls -lht               # Sort by modification time

# Navigate directories
cd ~/projects         # Go to projects directory
cd ..                 # Go up one directory
cd -                  # Go to previous directory
pwd                   # Print current directory path

# Create/delete files and directories
touch newfile.txt     # Create empty file
mkdir newdir          # Create directory
mkdir -p path/to/dir  # Create nested directories
rm file.txt           # Delete file
rm -rf directory/     # Delete directory and contents (BE CAREFUL!)

# Copy/move files
cp file.txt backup.txt              # Copy file
cp -r dir1/ dir2/                   # Copy directory recursively
mv oldname.txt newname.txt          # Rename/move file

# View file contents
cat file.txt          # Print entire file
head -n 20 file.txt   # First 20 lines
tail -n 20 file.txt   # Last 20 lines
tail -f logfile.log   # Follow file updates (great for logs)
less file.txt         # Paginated view (q to quit)

# Edit files
nano file.txt         # Simple text editor
vim file.txt          # Powerful text editor (steeper learning curve)
```

#### Finding Things

```bash
# Find files by name
find . -name "*.py"                    # All Python files in current dir
find ~/projects -name "README.md"      # Find README in projects
find . -type f -name "*.js"            # Only files (not dirs)
find . -type d -name "node_modules"    # Only directories

# Find files by content (grep)
grep "TODO" *.py                       # Search for "TODO" in Python files
grep -r "import" ~/projects            # Recursive search
grep -ri "api_key" .                   # Case-insensitive
grep -rn "function" *.js               # Show line numbers

# Find files modified recently
find . -mtime -1                       # Modified in last 24 hours
find . -mtime -7                       # Modified in last week
```

#### Package Management

```bash
# Search for packages
pkg search python

# Install package
pkg install python

# Update all packages
pkg update && pkg upgrade

# Remove package
pkg uninstall python

# List installed packages
pkg list-installed

# Show package info
pkg show python
```

#### Networking

```bash
# Download files
curl -O https://example.com/file.zip          # Download file
wget https://example.com/file.zip              # Alternative
curl -sL https://api.github.com/users/thisisbambam  # API request

# Check internet connection
ping google.com
ping -c 4 google.com                           # Ping 4 times only

# View IP address
curl ifconfig.me                               # Public IP

# Test port
nc -zv example.com 80                          # Check if port 80 is open
```

#### Process Management

```bash
# List running processes
ps aux                        # All processes
ps aux | grep python          # Only Python processes

# Kill process by PID
kill 12345                    # Graceful termination
kill -9 12345                 # Force kill

# Kill process by name
pkill python                  # Kill all Python processes
pkill -f "python app.py"      # Kill by full command

# Background/foreground jobs
python long_script.py &       # Run in background
jobs                          # List background jobs
fg %1                         # Bring job 1 to foreground
bg %1                         # Resume job 1 in background
```

---

### Termux Pro Tips

#### 1. Useful Aliases

Add these to `~/.bashrc`:

```bash
# Navigation
alias ..='cd ..'
alias ...='cd ../..'
alias ~='cd ~'

# Listing
alias ll='ls -lh'
alias la='ls -lha'
alias lt='ls -lht'      # Sort by time

# Git shortcuts
alias gs='git status'
alias ga='git add'
alias gc='git commit'
alias gp='git push'
alias gl='git pull'
alias glog='git log --oneline --graph --decorate'

# Safety
alias rm='rm -i'        # Confirm before deleting
alias cp='cp -i'        # Confirm before overwriting
alias mv='mv -i'        # Confirm before overwriting

# Reload bashrc
alias reload='source ~/.bashrc'
```

#### 2. Use `tmux` for Multiple Sessions

```bash
# Install tmux
pkg install tmux

# Start tmux session
tmux

# Tmux key bindings (after pressing Ctrl+b)
# c        Create new window
# n        Next window
# p        Previous window
# d        Detach from session
# ,        Rename window
# %        Split vertically
# "        Split horizontally
# arrow    Navigate splits

# Reattach to session
tmux attach
```

#### 3. Make Scripts Executable

```bash
# Create script
cat << 'EOF' > ~/bin/myscript.sh
#!/data/data/com.termux/files/usr/bin/bash
echo "Hello from my script!"
EOF

# Make executable
chmod +x ~/bin/myscript.sh

# Run from anywhere (if ~/bin is in PATH)
myscript.sh
```

---

## 7. AI CLI Tools

### Installation

```bash
# Gemini CLI (Google)
npm install -g @google/gemini-cli

# Claude Code (Anthropic)
npm install -g @anthropic-ai/claude-code

# GitHub Copilot CLI (GitHub)
gh extension install github/gh-copilot
```

---

### Authentication

#### Gemini CLI

```bash
# Get API key from https://ai.google.dev
# Set in environment
export GEMINI_API_KEY="your_gemini_api_key_here"

# Add to ~/.bashrc for persistence
echo 'export GEMINI_API_KEY="your_key_here"' >> ~/.bashrc
```

#### Claude Code

```bash
# Get API key from https://console.anthropic.com
export ANTHROPIC_API_KEY="your_anthropic_api_key_here"

# Add to ~/.bashrc
echo 'export ANTHROPIC_API_KEY="your_key_here"' >> ~/.bashrc

# Or use interactive auth
claude auth
```

#### GitHub Copilot CLI

```bash
# Authenticate via gh CLI (must have Copilot subscription)
gh auth login

# Verify Copilot access
gh copilot --version
```

---

### When to Use Which AI?

```
                  ┌─────────────────────────────────┐
                  │    Which AI Should I Use?       │
                  └────────────┬────────────────────┘
                               │
              ┌────────────────┼────────────────┐
              ▼                ▼                ▼
     ┌─────────────┐  ┌──────────────┐  ┌─────────────┐
     │  Need shell │  │ Need code    │  │ Need broad  │
     │  command?   │  │ analysis or  │  │ knowledge   │
     │             │  │ refactoring? │  │ or planning?│
     └──────┬──────┘  └──────┬───────┘  └──────┬──────┘
            │                │                  │
            ▼                ▼                  ▼
     ┌─────────────┐  ┌──────────────┐  ┌─────────────┐
     │   Copilot   │  │    Claude    │  │   Gemini    │
     │     CLI     │  │     Code     │  │     CLI     │
     └─────────────┘  └──────────────┘  └─────────────┘
```

---

### Gemini CLI Usage

```bash
# Ask a question
gemini ask "What is the difference between git merge and git rebase?"

# Multi-line question (interactive mode)
gemini ask

# Generate code
gemini ask "Write a Python script to parse CSV files"

# Get explanation
gemini ask "Explain OAuth 2.0 in simple terms"

# Load context from file
gemini /load ~/projects/my-app/README.md
gemini ask "How does the authentication work in this project?"

# Stream response (for long answers)
gemini ask --stream "Explain neural networks from scratch"

# Use specific model
gemini ask --model gemini-3.0-pro "Optimize this SQL query: SELECT * FROM users"
```

**Best Practices:**
- Use for research, planning, learning
- Great for explaining concepts
- Excellent for drafting documentation
- Load project context for better answers

---

### Claude Code Usage

```bash
# Start Claude Code session
claude

# Once in session:
# > analyze the code in src/
# > refactor this function to use async/await
# > explain what this class does

# Run specific command
claude ask "Review the error handling in auth.py"

# Analyze file
claude analyze src/main.py

# Suggest improvements
claude review .

# Generate tests
claude ask "Generate unit tests for the User class"
```

**Best Practices:**
- Use for deep code analysis
- Great for refactoring suggestions
- Excellent at understanding project structure
- Ask for code reviews before committing

---

### GitHub Copilot CLI Usage

```bash
# Suggest shell command
gh copilot suggest "compress all log files older than 7 days"

# Suggest git command
gh copilot suggest -t git "create a branch and push to remote"

# Suggest gh command
gh copilot suggest -t gh "merge all approved pull requests"

# Explain command
gh copilot explain "find . -type f -name '*.py' -exec grep -l 'TODO' {} \;"

# Explain git command
gh copilot explain "git rebase -i HEAD~3"
```

**Best Practices:**
- Use for quick shell/git commands
- Great for learning command syntax
- Always review suggestions before executing
- Use `explain` to understand complex commands

---

## 8. Pull Requests & Symbiotic Workflow

### What is a Pull Request?

A **Pull Request (PR)** is a request to merge your code changes into another branch (usually `main`). It's the core collaboration mechanism on GitHub.

**Think of it like this:**
1. You make changes in your own branch
2. You ask the project maintainer: "Please **pull** my changes into your branch"
3. Others review your code
4. If approved, your changes get merged

---

### PR Lifecycle

```
┌─────────────────────────────────────────────────────────────┐
│                    PULL REQUEST LIFECYCLE                    │
└─────────────────────────────────────────────────────────────┘

1. CREATE BRANCH
   git checkout -b feature-new-auth

2. MAKE CHANGES
   (edit files, test, iterate)

3. COMMIT CHANGES
   git add .
   git commit -m "feat: add OAuth authentication"

4. PUSH BRANCH
   git push -u origin feature-new-auth

5. CREATE PR
   gh pr create --title "Add OAuth authentication" \
                --body "Implements OAuth 2.0 for third-party login"

6. REVIEW PROCESS
   - Others review code
   - Leave comments
   - Request changes

7. ADDRESS FEEDBACK
   (make more commits to same branch)
   git add .
   git commit -m "fix: address review comments"
   git push

8. APPROVAL
   Reviewer: gh pr review 42 --approve

9. MERGE
   gh pr merge 42 --squash

10. CLEANUP
    git checkout main
    git pull
    git branch -d feature-new-auth
```

---

### Symbiotic Workflow Example

Here's how to use all three AI assistants together to create a pull request:

#### Step 1: Plan with Gemini

```bash
$ gemini ask "I need to add user authentication to my Flask app. What's the best approach?"

# Gemini responds with:
# - OAuth 2.0 vs JWT comparison
# - Recommended libraries (Flask-Login, Authlib)
# - Security considerations
# - Implementation steps
```

#### Step 2: Get Git Commands from Copilot

```bash
$ gh copilot suggest -t git "create a new branch for authentication feature"

# Copilot suggests:
# git checkout -b feature/user-auth
```

Execute the command:
```bash
$ git checkout -b feature/user-auth
```

#### Step 3: Implement with Claude

```bash
$ claude

# In Claude session:
> Implement OAuth authentication using Authlib in app.py
> Add login and logout routes
> Create user session management

# Claude analyzes your code structure and generates:
# - Updated app.py with OAuth setup
# - New auth.py module
# - Updated templates with login button
```

#### Step 4: Commit with Copilot's Help

```bash
$ git add .

$ gh copilot suggest -t git "write a good commit message for adding OAuth authentication"

# Copilot suggests:
# git commit -m "feat: implement OAuth 2.0 authentication
#
# - Add Authlib integration
# - Create login/logout endpoints
# - Implement session management
# - Update UI with login button
#
# Closes #42"
```

Execute:
```bash
$ git commit -m "feat: implement OAuth 2.0 authentication

- Add Authlib integration
- Create login/logout endpoints
- Implement session management
- Update UI with login button

Closes #42"
```

#### Step 5: Push and Create PR

```bash
$ git push -u origin feature/user-auth

$ gh pr create --title "Add OAuth 2.0 authentication" \
               --body "Implements user authentication using Authlib.

## Changes
- OAuth 2.0 integration with Google and GitHub
- Login/logout routes
- Session management
- Updated UI with login button

## Testing
- Manual testing with Google OAuth
- Session persistence verified

Closes #42"
```

#### Step 6: Review with Claude

Ask Claude to review before merging:

```bash
$ claude

> Review the changes in this branch before I merge
> Check for security issues in the authentication code
> Suggest any improvements

# Claude analyzes and provides:
# - Security review
# - Code quality feedback
# - Suggestions for improvements
```

#### Step 7: Merge

```bash
# If everything looks good, merge the PR
$ gh pr merge feature/user-auth --squash
```

---

### PR Best Practices

| ✅ DO | ❌ DON'T |
|-------|----------|
| Keep PRs small and focused | Create huge PRs with 50+ files |
| Write descriptive PR titles and descriptions | Use vague titles like "Updates" |
| Link related issues ("Closes #42") | Leave PRs orphaned without context |
| Respond to review comments promptly | Ignore feedback |
| Test changes before creating PR | Push untested code |
| Use draft PRs for work-in-progress | Mark incomplete work as ready |
| Squash commits when merging | Keep messy commit history |
| Delete branch after merging | Accumulate stale branches |

---

## 9. API Integration

### What is an API?

An **API (Application Programming Interface)** is a way for programs to talk to each other over the internet.

```
┌──────────────┐         ┌──────────────┐         ┌──────────────┐
│   Your App   │────────▶│   API Server │────────▶│   Database   │
│  (Termux)    │ Request │  (GitHub,    │         │              │
│              │◀────────│   Gemini,    │◀────────│              │
└──────────────┘ Response│   etc.)      │         └──────────────┘
```

**Example:**
- Your app sends: `GET https://api.github.com/users/thisisbambam`
- GitHub API responds: `{"login": "thisisbambam", "name": "...", ...}`

---

### Managing API Keys

API keys are like passwords for APIs. **Never commit them to Git!**

#### Creating `.env` File

```bash
# Create .env file (ignored by git)
cat << EOF > .env
GEMINI_API_KEY=AIzaSyXxXxXxXxXxXxXxXxXxXxXxXxXxXx
ANTHROPIC_API_KEY=sk-ant-xxxxxxxxxxxxxxxxxxxxxxxxxxx
GITHUB_TOKEN=ghp_xxxxxxxxxxxxxxxxxxxxxxxxxxx
EOF

# Protect it (only you can read/write)
chmod 600 .env
```

#### Add to `.gitignore`

```bash
# Add to .gitignore
echo ".env" >> .gitignore
```

#### Load Environment Variables

```bash
# In your script
source .env

# Or use export
export GEMINI_API_KEY="your_key_here"

# Add to ~/.bashrc for persistence
echo 'export GEMINI_API_KEY="your_key_here"' >> ~/.bashrc
source ~/.bashrc
```

---

### Where to Get API Keys

| Service | Where to Get Key | Documentation |
|---------|------------------|---------------|
| **Google Gemini** | [ai.google.dev](https://ai.google.dev) | [Docs](https://ai.google.dev/docs) |
| **Anthropic Claude** | [console.anthropic.com](https://console.anthropic.com) | [Docs](https://docs.anthropic.com) |
| **OpenAI** | [platform.openai.com](https://platform.openai.com/api-keys) | [Docs](https://platform.openai.com/docs) |
| **GitHub** | `gh auth token` or [Settings](https://github.com/settings/tokens) | [Docs](https://docs.github.com/en/rest/authentication) |

---

### Making API Calls with `curl`

```bash
# GET request (fetch data)
curl -X GET https://api.github.com/users/thisisbambam

# With authentication header
curl -H "Authorization: Bearer $GITHUB_TOKEN" \
     https://api.github.com/user

# POST request (send data)
curl -X POST https://api.example.com/users \
     -H "Content-Type: application/json" \
     -d '{"name": "thisisbambam", "email": "user@example.com"}'

# Pretty print JSON response (requires jq)
pkg install jq
curl -s https://api.github.com/users/thisisbambam | jq .

# Save response to file
curl -o response.json https://api.github.com/users/thisisbambam

# Example: Gemini API call
curl -X POST "https://generativelanguage.googleapis.com/v1/models/gemini-3.0-pro:generateContent?key=$GEMINI_API_KEY" \
     -H "Content-Type: application/json" \
     -d '{
       "contents": [{
         "parts": [{"text": "Explain quantum computing"}]
       }]
     }'
```

---

## 10. Building APKs

### Overview

To distribute Android apps, you need to build an APK (Android Package) file.

```
┌──────────┐      ┌──────────┐      ┌──────────┐      ┌──────────┐      ┌──────────┐
│  Your    │─────▶│Framework │─────▶│  Build   │─────▶│   Sign   │─────▶│Distribute│
│  Code    │      │(Kivy,etc)│      │  (APK)   │      │   APK    │      │(Play,etc)│
└──────────┘      └──────────┘      └──────────┘      └──────────┘      └──────────┘
```

---

### Option 1: Python with Kivy + Buildozer

Perfect for Python apps (like Go game AI!).

#### Installation

```bash
# Install dependencies (Termux)
pkg install -y python clang make libjpeg-turbo libpng

# Install Kivy
pip install kivy

# Install Buildozer
pip install buildozer

# Install Cython (required for building)
pip install cython
```

#### Project Structure

```
my-app/
├── main.py              # Your main app file
├── buildozer.spec       # Build configuration
└── requirements.txt     # Python dependencies
```

#### `main.py` Example

```python
from kivy.app import App
from kivy.uix.label import Label

class MyApp(App):
    def build(self):
        return Label(text='Hello from Termux!')

if __name__ == '__main__':
    MyApp().run()
```

#### `buildozer.spec`

```ini
[app]
title = My Awesome App
package.name = myapp
package.domain = org.thisisbambam

source.dir = .
source.include_exts = py,png,jpg,kv,atlas

version = 0.1

requirements = python3,kivy

orientation = portrait
fullscreen = 0

android.permissions = INTERNET
android.api = 31
android.minapi = 21

[buildozer]
log_level = 2
warn_on_root = 1
```

#### Build APK

```bash
# Initialize buildozer
buildozer init

# Build debug APK
buildozer -v android debug

# Output: bin/myapp-0.1-debug.apk
```

---

### Option 2: Web App → APK

Convert web apps (HTML/CSS/JS) to APKs.

#### Using Capacitor

```bash
# Install Node.js dependencies
npm install -g @capacitor/cli @capacitor/core @capacitor/android

# Initialize Capacitor in your web project
cd my-web-app
npx cap init "My App" "com.thisisbambam.myapp"

# Add Android platform
npx cap add android

# Build web assets
npm run build

# Copy to Android project
npx cap sync

# Open in Android Studio (or build with Gradle)
npx cap open android
```

---

### Option 3: GitHub Actions for Automated APK Builds

Create `.github/workflows/build-apk.yml`:

```yaml
name: Build Android APK

on:
  push:
    branches: [main]
  pull_request:
    branches: [main]

jobs:
  build:
    runs-on: ubuntu-latest

    steps:
    - name: Checkout code
      uses: actions/checkout@v3

    - name: Set up Python
      uses: actions/setup-python@v4
      with:
        python-version: '3.10'

    - name: Install dependencies
      run: |
        pip install buildozer
        pip install kivy
        sudo apt-get update
        sudo apt-get install -y build-essential git python3-dev

    - name: Build APK with Buildozer
      run: |
        buildozer -v android debug

    - name: Upload APK artifact
      uses: actions/upload-artifact@v3
      with:
        name: app-debug
        path: bin/*.apk

    - name: Create Release (if tagged)
      if: startsWith(github.ref, 'refs/tags/')
      uses: softprops/action-gh-release@v1
      with:
        files: bin/*.apk
      env:
        GITHUB_TOKEN: ${{ secrets.GITHUB_TOKEN }}
```

**Usage:**
1. Push code to GitHub
2. GitHub Actions automatically builds APK
3. Download from Actions tab
4. On tagged releases, APK attached automatically

---

## 11. Best Practices & Cheatsheets

### Git Commit Message Format

Follow conventional commit format:

```
<type>(<scope>): <subject>

<body>

<footer>
```

**Types:**
- `feat`: New feature
- `fix`: Bug fix
- `docs`: Documentation changes
- `style`: Formatting (no code change)
- `refactor`: Code restructuring
- `test`: Adding tests
- `chore`: Maintenance tasks

**Examples:**

```bash
# Simple feature
git commit -m "feat: add user login button"

# Bug fix with details
git commit -m "fix(auth): prevent double login attempts

Users could click login button multiple times, causing
duplicate sessions. Added disabled state during auth."

# Breaking change
git commit -m "feat(api): change response format

BREAKING CHANGE: API now returns JSON instead of XML"
```

---

### Daily Workflow Cheatsheet

```bash
# 1. Start of day - update local repo
cd ~/projects/my-project
git pull

# 2. Create feature branch
git checkout -b feature/new-feature

# 3. Make changes
# (edit files...)

# 4. Check what changed
git status
git diff

# 5. Stage and commit
git add .
git commit -m "feat: add new feature"

# 6. Push to remote
git push -u origin feature/new-feature

# 7. Create PR
gh pr create --title "Add new feature" --body "Description..."

# 8. After PR is merged, cleanup
git checkout main
git pull
git branch -d feature/new-feature
```

---

### Emergency Commands Cheatsheet

```bash
# 😱 "I committed to wrong branch!"
git reset --soft HEAD~1    # Undo commit, keep changes
git stash                  # Save changes
git checkout correct-branch
git stash pop              # Restore changes
git add .
git commit -m "Your message"

# 😱 "I need to undo last commit!"
git reset --soft HEAD~1    # Undo commit, keep changes staged
git reset HEAD~1           # Undo commit, keep changes unstaged
git reset --hard HEAD~1    # Undo commit, DELETE changes (DANGEROUS!)

# 😱 "I messed up, restore from remote!"
git fetch origin
git reset --hard origin/main

# 😱 "I accidentally deleted a file!"
git checkout HEAD -- filename.txt

# 😱 "My working directory is a mess!"
git stash                  # Save everything
git stash clear            # Clear all stashes (if you don't need them)

# 😱 "I want to abandon all local changes!"
git reset --hard HEAD
git clean -fd              # Remove untracked files

# 😱 "Merge conflict! Help!"
git status                 # See conflicted files
# Edit files, resolve conflicts (look for <<<<<<, ======, >>>>>>)
git add .
git commit                 # Completes merge
```

---

### AI Quick Reference

```bash
# GEMINI - Research & Planning
gemini ask "How does OAuth 2.0 work?"
gemini ask "Best practices for Python project structure"
gemini ask "Explain git rebase vs merge with examples"

# CLAUDE - Code Analysis & Refactoring
claude
> analyze the code in src/
> suggest improvements for app.py
> refactor this class to be more modular

# COPILOT - Shell & Git Commands
gh copilot suggest "find large files in git history"
gh copilot suggest -t git "squash last 3 commits"
gh copilot explain "docker-compose up --build -d"
```

---

### File Organization Template

```
project-name/
├── .github/
│   └── workflows/
│       └── ci.yml              # GitHub Actions
├── docs/
│   ├── AGENTIC_CLI_BIBLE.md    # This guide!
│   └── QUICK_REFERENCE.md      # Cheatsheet
├── src/                        # Source code
│   ├── main.py
│   └── utils.py
├── tests/                      # Unit tests
│   └── test_main.py
├── .env.example                # API key template
├── .gitignore                  # Ignore patterns
├── CLAUDE.md                   # Claude context
├── GEMINI.md                   # Gemini context
├── README.md                   # Project overview
├── requirements.txt            # Python dependencies
└── setup.sh                    # Setup script
```

---

## 12. Resources

### Official Documentation

| Tool | Documentation | API Reference |
|------|--------------|---------------|
| **Git** | [git-scm.com/doc](https://git-scm.com/doc) | [git-scm.com/docs](https://git-scm.com/docs) |
| **GitHub** | [docs.github.com](https://docs.github.com) | [docs.github.com/rest](https://docs.github.com/rest) |
| **GitHub CLI** | [cli.github.com/manual](https://cli.github.com/manual) | - |
| **Termux** | [wiki.termux.com](https://wiki.termux.com) | - |
| **Gemini** | [ai.google.dev/docs](https://ai.google.dev/docs) | [ai.google.dev/api](https://ai.google.dev/api) |
| **Claude** | [docs.anthropic.com](https://docs.anthropic.com) | [docs.anthropic.com/en/api](https://docs.anthropic.com/en/api) |
| **Kivy** | [kivy.org/doc/stable](https://kivy.org/doc/stable) | - |
| **Buildozer** | [buildozer.readthedocs.io](https://buildozer.readthedocs.io) | - |

---

### Community Resources

- **Git Cheatsheet**: [training.github.com/downloads/github-git-cheat-sheet](https://training.github.com/downloads/github-git-cheat-sheet)
- **Termux Wiki**: [wiki.termux.com/wiki/Main_Page](https://wiki.termux.com/wiki/Main_Page)
- **Termux Reddit**: [reddit.com/r/termux](https://reddit.com/r/termux)
- **GitHub Community**: [github.community](https://github.community)

---

### YouTube Tutorials

- **Git for Beginners**: Search "Git Tutorial for Beginners"
- **GitHub Actions**: Search "GitHub Actions Tutorial"
- **Termux Setup**: Search "Termux Complete Setup"
- **Kivy for Android**: Search "Kivy Buildozer APK Tutorial"

---

## Conclusion

You now have a complete reference for:
- Git version control
- GitHub collaboration
- Termux development environment
- AI CLI tools (Gemini, Claude, Copilot)
- Symbiotic workflows combining all three AIs
- Building and distributing Android apps

**Remember the symbiotic approach:**
1. **Plan** with Gemini (broad knowledge)
2. **Execute** commands with Copilot (shell/git expert)
3. **Implement** with Claude (deep code analysis)
4. **Collaborate** with GitHub (PRs, issues, workflows)

---

**Happy coding, @thisisbambam! 🚀**

*This guide is optimized for Termux on Android. Adapt as needed for other environments.*

---

**Last Updated:** 2026-01-10
**Version:** 1.0.0
**License:** MIT
