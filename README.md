# GemCLI_V1.0 - Symbiotic AI CLI Workspace

> A powerful multi-AI CLI environment for Termux on Android, enabling seamless collaboration between Gemini, GitHub Copilot, and Claude AI assistants.

## 🌟 Project Purpose

**GemCLI_V1.0** is a workspace that brings together three cutting-edge AI CLI tools to work symbiotically on Android devices via Termux:

- **🤖 Gemini CLI** - Google's versatile AI assistant for quick answers and creative solutions
- **👨‍💻 GitHub Copilot CLI** - GitHub's code companion for command suggestions and explanations
- **🧠 Claude Code CLI** - Anthropic's sophisticated coding assistant for complex implementations

Each AI has unique strengths, and together they create a powerful development environment that's greater than the sum of its parts.

## ✨ Why Symbiotic Workflows?

Different AI assistants excel at different tasks:

| AI Assistant | Best For |
|--------------|----------|
| **Gemini CLI** | Quick research, brainstorming, general queries, creative problem-solving |
| **GitHub Copilot CLI** | Git workflows, shell commands, GitHub operations, quick code suggestions |
| **Claude Code CLI** | Deep code analysis, refactoring, complex implementations, detailed explanations |

By using them together, you can:
- 🔍 Research with Gemini
- 💻 Implement with Claude
- 🚀 Deploy with Copilot's git expertise

## 🚀 Quick Start

### Prerequisites

- Android device with Termux installed
- Internet connection
- API keys for Gemini and Claude (see [Getting API Keys](#getting-api-keys))
- GitHub account for Copilot

### Installation

1. **Clone this repository:**
   ```bash
   git clone https://github.com/thisisbambam/GemCLI_V1.0.git
   cd GemCLI_V1.0
   ```

2. **Run the setup script:**
   ```bash
   chmod +x setup.sh
   ./setup.sh
   ```

3. **Configure your API keys:**
   ```bash
   cp .env.example .env
   nano .env  # Add your API keys
   ```

4. **Authenticate with GitHub:**
   ```bash
   gh auth login
   ```

5. **Reload your shell:**
   ```bash
   source ~/.bashrc  # or ~/.zshrc
   ```

That's it! You're ready to use all three AI assistants.

## 📚 Getting API Keys

### Gemini API Key
1. Visit [Google AI Studio](https://aistudio.google.com/app/apikey)
2. Sign in with your Google account
3. Click "Create API Key"
4. Copy the key to your `.env` file

### Anthropic Claude API Key
1. Visit [Anthropic Console](https://console.anthropic.com/)
2. Sign up or sign in
3. Navigate to API Keys section
4. Create a new API key
5. Copy the key to your `.env` file

### GitHub Authentication
- GitHub Copilot requires GitHub authentication
- Run `gh auth login` and follow the interactive prompts
- You'll need a GitHub account with Copilot access

## 💡 Usage Examples

### Gemini CLI

**Basic usage:**
```bash
gemini "What's the best way to optimize Node.js performance?"
```

**Using the alias:**
```bash
gai "Explain quantum computing in simple terms"
```

**Interactive mode:**
```bash
gemini
# Then type your questions interactively
```

**Best for:**
- Quick research questions
- Brainstorming ideas
- General knowledge queries
- Creative problem-solving
- Getting multiple perspectives

### GitHub Copilot CLI

**Get command suggestions:**
```bash
gh copilot suggest "list all files modified in the last week"
# or use the alias
cop "find large files in this directory"
```

**Explain shell commands:**
```bash
gh copilot explain "tar -xzvf archive.tar.gz"
# or use the alias
copex "git rebase -i HEAD~3"
```

**Git workflow assistance:**
```bash
cop "commit all changes with a descriptive message"
cop "undo the last commit but keep changes"
```

**Best for:**
- Git operations and commands
- Shell command suggestions
- Explaining complex commands
- GitHub workflow automation
- Quick CLI assistance

### Claude Code CLI

**Code analysis and implementation:**
```bash
claude-code "refactor this function to be more efficient"
# or use the alias
claude "implement a binary search tree in Python"
```

**Complex problem-solving:**
```bash
claude "design a scalable architecture for a real-time chat app"
```

**Code review:**
```bash
claude "review this code for security vulnerabilities"
```

**Best for:**
- Detailed code implementation
- Refactoring and optimization
- Architecture design
- Security analysis
- Complex algorithm implementation
- In-depth code explanations

## 🤝 Symbiotic Workflow Examples

### Example 1: Building a New Feature

```bash
# Step 1: Research with Gemini
gai "What are the best practices for implementing OAuth2?"

# Step 2: Implement with Claude
claude "implement OAuth2 authentication in Express.js with security best practices"

# Step 3: Commit with Copilot's help
cop "commit these changes with a good message"
```

### Example 2: Debugging and Fixing

```bash
# Step 1: Quick diagnosis with Gemini
gai "Why would a Node.js app crash with ENOMEM?"

# Step 2: Deep analysis with Claude
claude "analyze this code for memory leaks and suggest fixes"

# Step 3: Git operations with Copilot
copex "git bisect"  # Learn how to find the problematic commit
```

### Example 3: Learning and Implementation

```bash
# Step 1: Learn with Gemini
gai "Explain the difference between async/await and Promises"

# Step 2: Implement with Claude
claude "convert this Promise-based code to async/await with proper error handling"

# Step 3: Share with Copilot
cop "create a pull request with these changes"
```

## 📁 Repository Structure

```
GemCLI_V1.0/
├── README.md           # This file - main documentation
├── GEMINI.md          # Instructions for Gemini CLI
├── CLAUDE.md          # Instructions for Claude Code CLI
├── setup.sh           # Automated setup script for Termux
├── .env.example       # Template for environment variables
└── .gitignore         # Git ignore rules
```

## 🛠️ Configuration

### Environment Variables

The `.env` file stores your API keys securely:

```bash
# Gemini CLI
GEMINI_API_KEY=your_gemini_api_key_here

# Anthropic Claude
ANTHROPIC_API_KEY=your_anthropic_api_key_here

# GitHub (handled by gh auth login)
# GITHUB_TOKEN=your_github_token_here
```

### Shell Aliases

The setup script creates convenient aliases:

- `gai` → `gemini` (Gemini AI)
- `copilot` → `gh copilot` (GitHub Copilot)
- `cop` → `gh copilot suggest` (Quick suggestions)
- `copex` → `gh copilot explain` (Explain commands)
- `claude` → `claude-code` (Claude Code CLI)

## 🔧 Troubleshooting

### "Command not found" errors

**Problem:** CLI tools aren't recognized after installation.

**Solution:**
```bash
# Reload your shell configuration
source ~/.bashrc  # or ~/.zshrc

# Or restart Termux
exit  # then reopen Termux
```

### API key errors

**Problem:** "Invalid API key" or authentication failures.

**Solution:**
1. Check your `.env` file has the correct keys
2. Ensure no extra spaces or quotes around keys
3. Verify keys are valid in their respective consoles
4. Re-export environment variables:
   ```bash
   export $(cat .env | xargs)
   ```

### GitHub Copilot not working

**Problem:** Copilot commands fail or ask for authentication.

**Solution:**
```bash
# Re-authenticate with GitHub
gh auth login

# Check authentication status
gh auth status

# Verify Copilot extension is installed
gh extension list
```

### npm installation failures

**Problem:** npm packages fail to install.

**Solution:**
```bash
# Update npm to latest version
npm install -g npm

# Clear npm cache
npm cache clean --force

# Try installing again
./setup.sh
```

## 🎯 Best Practices

### Choosing the Right AI

1. **Start with Gemini** for:
   - Quick questions
   - Research and exploration
   - Multiple viewpoints
   - General knowledge

2. **Use Copilot** for:
   - Git and GitHub operations
   - Shell command help
   - Quick code snippets
   - Command explanations

3. **Turn to Claude** for:
   - Complex implementations
   - Code refactoring
   - Security analysis
   - Detailed explanations
   - Architecture decisions

### Security Best Practices

- ✅ Never commit your `.env` file
- ✅ Rotate API keys regularly
- ✅ Use environment variables for secrets
- ✅ Review generated code before executing
- ✅ Keep dependencies updated

### Workflow Optimization

- 🔄 Use each AI for its strengths
- 📝 Document complex solutions
- 🧪 Test AI-generated code
- 💬 Provide context in prompts
- 🔍 Verify critical operations

## 🤔 FAQ

**Q: Can I use this on regular Linux/macOS?**
A: Yes! While optimized for Termux, the setup works on any Unix-like system. You may need to adjust the shebang in `setup.sh`.

**Q: Do I need all three AI CLIs?**
A: No, you can use any combination. The symbiotic workflow is most powerful with all three, but each works independently.

**Q: Are there costs involved?**
A: Gemini and Claude APIs have free tiers with usage limits. GitHub Copilot requires a subscription. Check each provider's pricing.

**Q: Can I use this for commercial projects?**
A: Check each AI provider's terms of service. Generally, the CLIs can be used commercially, but generated code may have specific license requirements.

**Q: How do I update the AI CLIs?**
A: Run `./setup.sh` again - it's idempotent and will update existing installations.

## 🔄 Updating

To update all AI CLI tools:

```bash
# Re-run the setup script
./setup.sh

# Or update individually
npm update -g @google/gemini-cli
npm update -g @anthropic-ai/claude-code
gh extension upgrade gh-copilot
```

## 🤝 Contributing

Contributions are welcome! If you have ideas to improve the symbiotic workflow:

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test on Termux if possible
5. Submit a pull request

## 📄 License

This project is open source. Check individual AI CLI tools for their respective licenses.

## 🙏 Acknowledgments

- Google for Gemini AI
- Anthropic for Claude
- GitHub for Copilot
- Termux community for Android CLI support

## 📞 Support

- **Issues**: Open an issue on GitHub
- **Discussions**: Use GitHub Discussions
- **Documentation**: Check GEMINI.md and CLAUDE.md for AI-specific instructions

---

**Built with ❤️ for the Termux and AI development community**

*Empowering developers with symbiotic AI workflows on Android* 🚀
