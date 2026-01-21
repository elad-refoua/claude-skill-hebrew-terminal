---
name: hebrew-terminal
description: Launch Claude Code in Git Bash (mintty) with full Hebrew/RTL support. Use when Hebrew text displays incorrectly in PowerShell or VS Code terminal.
---

# Hebrew Terminal Launcher

This skill launches Claude Code in a new Git Bash (mintty) terminal with proper Hebrew/RTL text rendering.

## Why?

PowerShell and VS Code's integrated terminal don't properly support bidirectional (RTL) text rendering. Git Bash's mintty terminal has full Unicode bidirectional support.

## Instructions

When the user invokes this skill:

1. Ask if they want Chrome browser automation mode:
   - Option 1: Standard mode
   - Option 2: With Chrome (browser automation)

2. Run the launch script with the appropriate mode:
   ```bash
   # For standard mode:
   bash ~/.claude/skills/hebrew-terminal/launch.sh

   # For Chrome mode:
   bash ~/.claude/skills/hebrew-terminal/launch.sh --chrome
   ```

3. Tell the user a new terminal window will open with Claude Code.

## Requirements

- Git for Windows (https://git-scm.com/download/win)
- Claude Code installed and in PATH
