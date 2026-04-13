#!/usr/bin/env bash
# PreToolUse Bash hook: blocks deploy commands when current branch != main.
#
# Protects against the classic mistake of deploying from a feature branch
# or develop when you meant to deploy from main.
#
# Triggers on: deploy.sh, git push origin main, gh workflow run deploy.
# On mismatch: exit 2 (tool call is cancelled, stderr is shown to model).

set -euo pipefail

TOOL_INPUT="${CLAUDE_TOOL_INPUT:-}"

# Exit silently if no input
if [[ -z "$TOOL_INPUT" ]]; then
    exit 0
fi

# Only trigger on commands that actually initiate a deploy.
# Deliberately narrow — don't catch git status, git log, etc.
if ! echo "$TOOL_INPUT" | grep -qE '(deploy\.sh|git push origin main|git push.*main|gh workflow run)'; then
    exit 0
fi

# Allow pushing develop branch from anywhere
if echo "$TOOL_INPUT" | grep -qE 'git push origin develop'; then
    exit 0
fi

current_branch=$(git rev-parse --abbrev-ref HEAD 2>/dev/null || echo "unknown")

if [[ "$current_branch" != "main" ]]; then
    echo "BLOCKED: deploy command running from branch '$current_branch', must be on main." >&2
    echo "Merge your changes to main first, then deploy." >&2
    exit 2
fi

exit 0
