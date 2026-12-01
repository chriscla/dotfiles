#!/bin/bash

input=$(cat)

git_info=$(echo "$input" | bash ~/.claude/statusline-command.sh)
context_pct=$(echo "$input" | ccstatusline)
model=$(echo "$input" | jq -r '.model.display_name // empty' 2>/dev/null)

# Profile badge: when running under an alternate config dir (e.g. CLAUDE_CONFIG_DIR=~/.claude-cvp
# via the claude-cvp alias), lead with a high-contrast label naming it ("CVP").
badge=""
if [ -n "$CLAUDE_CONFIG_DIR" ] && [ "${CLAUDE_CONFIG_DIR%/}" != "$HOME/.claude" ]; then
  profile=$(basename "${CLAUDE_CONFIG_DIR%/}")
  profile=${profile#.claude-}
  profile=${profile#.}
  badge=$(printf '\033[1;30;43m %s \033[0m ' "$(echo "$profile" | tr '[:lower:]' '[:upper:]')")
fi

if [ -n "$model" ]; then
  printf '%s%s | %s | \033[01;35m%s\033[00m' "$badge" "$git_info" "$context_pct" "$model"
else
  printf '%s%s | %s' "$badge" "$git_info" "$context_pct"
fi
