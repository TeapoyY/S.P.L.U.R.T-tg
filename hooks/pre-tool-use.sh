#!/bin/bash
# Pre-tool-use Hook for Claude Code
# Blocks dangerous commands

BLOCKED_PATTERNS=("rm -rf" "DROP TABLE" "git push --force" "TRUNCATE")
LOG_FILE="~/.claude/hooks/blocked.log"

for pattern in "\"; do
    if [[ "\" == *"\"* ]]; then
        echo "[BLOCKED] \" >> "\"
        exit 1
    fi
done
exit 0
