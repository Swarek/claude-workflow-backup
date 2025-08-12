# Claude Workflow Backup

This repository contains a complete backup of Claude Code configurations for reproducing the same workflow on Windows.

## Structure

```
claude-workflow-backup/
├── user/
│   └── .claude/        # Configuration from ~/.claude/
├── Documents/
│   └── .claude/        # Configuration from ~/Documents/.claude/
└── README.md          # This file
```

## Installation on Windows

### 1. Install Claude Code

First, install Claude Code on Windows following the official documentation.

### 2. Restore User Configuration

Copy the contents of `user/.claude/` to your Windows user directory:

```powershell
# Windows PowerShell
xcopy /E /I "user\.claude" "%USERPROFILE%\.claude"
```

Or manually:
- Navigate to `C:\Users\YourUsername\`
- Copy the `.claude` folder from `user/` directory

### 3. Restore Documents Configuration

Copy the contents of `Documents/.claude/` to your Documents folder:

```powershell
# Windows PowerShell
xcopy /E /I "Documents\.claude" "%USERPROFILE%\Documents\.claude"
```

### 4. Verify Installation

After copying the configurations, verify that Claude Code recognizes them:

```bash
claude-b --version
```

Check that your custom agents, commands, and hooks are available:

```bash
# List available agents
ls ~/.claude/agents/

# List custom commands
ls ~/.claude/commands/

# List hooks
ls ~/.claude/hooks/
```

## Configuration Contents

### Agents
Custom AI agents with specialized capabilities for various tasks.

### Commands
Custom slash commands for enhanced productivity.

### Hooks
Automation hooks that trigger on specific events.

### Settings
Personal settings and preferences for Claude Code.

## Notes

- These configurations are personal workflow optimizations
- Ensure Claude Code is properly installed before restoring configurations
- Some paths may need adjustment for Windows compatibility
- Check file permissions after copying

## Backup Date

Created: $(date)
Platform: macOS

---

This backup was created to transfer a complete Claude Code workflow from macOS to Windows.