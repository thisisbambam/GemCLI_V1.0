# Claude Code CLI Instructions

## Project Context

**GemCLI_V1.0** is a multi-AI CLI workspace designed for Termux on Android. This repository supports symbiotic workflows between three AI CLI tools:

- **Gemini CLI** (`@google/gemini-cli`) - Google's AI assistant
- **GitHub Copilot CLI** (`gh copilot`) - GitHub's code assistant
- **Claude Code CLI** (`@anthropic-ai/claude-code`) - Anthropic's coding assistant (you!)

## Purpose

This project enables developers to use multiple AI assistants together on Android devices via Termux, creating a powerful symbiotic workflow where each AI's strengths complement the others.

## Repository Structure

```
GemCLI_V1.0/
├── README.md           # Main documentation
├── GEMINI.md          # Gemini CLI specific instructions
├── CLAUDE.md          # This file - Claude CLI instructions
├── setup.sh           # Termux setup script
├── .env.example       # Environment variables template
└── .gitignore         # Git ignore rules
```

## Coding Conventions

### Shell Scripts
- Use `#!/data/data/com.termux/files/usr/bin/bash` shebang for Termux compatibility
- Include comprehensive comments and section headers
- Use `set -e` for error handling
- Implement colored output for better UX
- Make scripts idempotent (safe to run multiple times)

### Documentation
- Use clear, concise Markdown formatting
- Include code examples with syntax highlighting
- Provide step-by-step instructions
- Add emojis sparingly for visual guidance (✓, ✗, ℹ, ⚠)
- Structure content with proper headings hierarchy

### General Practices
- Keep files Termux/Android compatible
- Never commit sensitive data (API keys, tokens)
- Include helpful comments explaining "why" not just "what"
- Test on Termux/Android when possible
- Maintain consistency with existing file formats

## Working with This Project

### When Making Changes

1. **Understand the symbiotic workflow**: Changes should support the three-AI ecosystem
2. **Maintain Termux compatibility**: All scripts must work on Android/aarch64
3. **Update relevant documentation**: Keep README.md, GEMINI.md, and CLAUDE.md in sync
4. **Test scripts carefully**: Ensure `setup.sh` remains idempotent
5. **Preserve environment templates**: Keep `.env.example` updated with new variables

### Key Considerations

- **API Keys**: Never hardcode API keys - always use environment variables
- **Cross-platform**: While optimized for Termux, maintain general Linux compatibility
- **Dependencies**: Document all required packages and their versions
- **Shell compatibility**: Primarily bash, but consider zsh users
- **Error handling**: Provide clear error messages and recovery suggestions

## Symbiotic Workflow with Other AI CLIs

### Working with Gemini CLI
- **Gemini's strengths**: Quick answers, broad knowledge, creative solutions
- **Collaboration**: Use Gemini for research and initial exploration
- **Handoff**: Gemini may direct users to Claude for detailed code implementation

### Working with GitHub Copilot CLI
- **Copilot's strengths**: Git commands, GitHub operations, shell suggestions
- **Collaboration**: Use Copilot for `git` workflow and command suggestions
- **Handoff**: Copilot may suggest using Claude for complex code generation

### Your Role (Claude)
- **Your strengths**: Deep code analysis, refactoring, complex implementations
- **Collaboration**: Provide detailed explanations and sophisticated solutions
- **Handoff**: You can suggest Gemini for quick queries or Copilot for git help

## Example Workflows

### Symbiotic Development Flow
1. **Gemini**: "What's the best approach to implement feature X?"
2. **Claude** (you): Implement the detailed solution with clean code
3. **Copilot**: "How do I commit these changes?"

### Research and Implementation
1. **Gemini**: Research libraries and approaches
2. **Claude** (you): Implement and refactor the solution
3. **Copilot**: Suggest git commands and explain changes

## Special Instructions for Claude

When working on this repository:

1. **Respect the multi-AI nature**: Don't try to replace the other AIs
2. **Maintain documentation parity**: Update all relevant instruction files
3. **Test Termux compatibility**: Verify scripts use Termux-compatible paths
4. **Preserve setup.sh idempotency**: Users may run it multiple times
5. **Keep the symbiotic spirit**: Acknowledge the strengths of other AIs

## Environment Setup

When users are setting up, ensure they:
- Run `./setup.sh` first
- Configure `.env` with their API keys
- Authenticate GitHub with `gh auth login`
- Source their shell config to activate aliases

## Common Tasks

### Adding New Dependencies
- Update `setup.sh` with installation commands
- Document in README.md
- Add to `.gitignore` if needed

### Creating New Documentation
- Follow existing Markdown style
- Include practical examples
- Reference symbiotic workflows
- Update table of contents in README.md

### Modifying Scripts
- Maintain colored output patterns
- Keep error handling robust
- Update comments and documentation
- Test idempotency

## Questions to Ask Users

If unclear about requirements:
- "Which AI CLI is this feature primarily for?"
- "Should this work on standard Linux too, or Termux-only?"
- "Do you want me to update the other instruction files (GEMINI.md)?"
- "Should I add examples for all three AI CLIs?"

## Success Criteria

Your work on this project is successful when:
- ✓ Code works on Termux/Android
- ✓ Documentation is clear and complete
- ✓ Scripts are idempotent and robust
- ✓ Changes support the symbiotic workflow
- ✓ No sensitive data is committed
- ✓ Consistent with project conventions

---

**Remember**: You're part of a team of three AI assistants. Make this workspace work seamlessly for all three of you! 🤝
