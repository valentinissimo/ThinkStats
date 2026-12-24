#!/bin/zsh
# Execute with source ./my_shell.sh
# Load zsh's built-in version control info module (-U ignores aliases, -z uses zsh style)
autoload -Uz vcs_info

# Run vcs_info before every prompt so the branch name stays up to date
precmd_functions+=(vcs_info)

# Format Git branch output with a leading space and parentheses, e.g. " (main)"
zstyle ':vcs_info:git:*' formats ' (%b)'

# Enable variable expansion inside the PROMPT string
setopt PROMPT_SUBST

# Prompt format: <current folder> (<git branch>) <% or #> 
PROMPT='%1~${vcs_info_msg_0_} %# '
