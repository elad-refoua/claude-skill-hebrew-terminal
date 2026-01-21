# Hebrew Terminal - Claude Code Skill

A Claude Code skill that launches Claude in Git Bash (mintty) with proper Hebrew/RTL text rendering support.

## The Problem

PowerShell and VS Code's integrated terminal don't properly render Hebrew (RTL) text in Claude Code. Text appears reversed or broken.

## The Solution

Git Bash's mintty terminal has full Unicode bidirectional text support. This skill launches Claude Code in a new mintty window with proper Hebrew rendering.

## Installation

```bash
git clone https://github.com/elad-refoua/claude-skill-hebrew-terminal.git ~/.claude/skills/hebrew-terminal
```

## Requirements

1. **Git for Windows** - https://git-scm.com/download/win
2. **Claude Code** - installed and in PATH

## Usage

In Claude Code, type:
```
/hebrew-terminal
```

You'll be asked to choose:
1. **Standard mode** - Regular Claude Code
2. **Chrome mode** - With browser automation enabled

A new Git Bash window will open with Claude Code and full Hebrew support.

## Files

- `SKILL.md` - Skill definition for Claude Code
- `launch.sh` - Bash script that launches mintty with proper settings
- `README.md` - This file

## How It Works

The skill uses mintty (Git Bash's terminal) with these settings:
- `BidiRendering=1` - Enables bidirectional text rendering
- `Charset=UTF-8` - Full Unicode support
- `Font=Consolas` - Font with good Hebrew character support

## License

MIT - Feel free to share and modify!
