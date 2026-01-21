#!/bin/bash
# Hebrew Terminal Launcher for Claude Code
# Launches Claude in Git Bash (mintty) with RTL support

CHROME_MODE=false
if [[ "$1" == "--chrome" ]]; then
    CHROME_MODE=true
fi

# Get current working directory
WORK_DIR="$(pwd)"

# Find Git installation
GITPATH=""
if [[ -f "/c/Program Files/Git/usr/bin/mintty.exe" ]]; then
    GITPATH="/c/Program Files/Git"
elif [[ -f "/c/Program Files (x86)/Git/usr/bin/mintty.exe" ]]; then
    GITPATH="/c/Program Files (x86)/Git"
elif [[ -f "$LOCALAPPDATA/Programs/Git/usr/bin/mintty.exe" ]]; then
    GITPATH="$LOCALAPPDATA/Programs/Git"
fi

if [[ -z "$GITPATH" ]]; then
    echo "ERROR: Git Bash not found!"
    echo "Please install Git for Windows from: https://git-scm.com/download/win"
    exit 1
fi

# Build the command
if [[ "$CHROME_MODE" == "true" ]]; then
    TITLE="Claude Code + Chrome (Hebrew)"
    CLAUDE_CMD="claude --mcp-config ~/.claude/chrome/mcp-config.json"
else
    TITLE="Claude Code (Hebrew)"
    CLAUDE_CMD="claude"
fi

# Launch mintty with Hebrew/RTL settings
"$GITPATH/usr/bin/mintty.exe" \
    --title "$TITLE" \
    -o FontHeight=12 \
    -o Font="Consolas" \
    -o BidiRendering=1 \
    -o Charset=UTF-8 \
    /usr/bin/bash -lc "cd '$WORK_DIR' && exec $CLAUDE_CMD" &

echo "Launched Claude Code in Git Bash with Hebrew support."
echo "A new terminal window should open."
