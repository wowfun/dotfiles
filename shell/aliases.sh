alias tat='tmux a -t'
alias uti='uv tool install'
alias duh='du -hd 1 | sort -hr'
alias hfc='hgc file clean -r project_default ./ -y'
alias hfcp='hgc file clean -r project_default "${PROJS%/}/rsiversi" "${PROJS%/}/psycheval" -y'

alias cxbp='codex --dangerously-bypass-approvals-and-sandbox'
alias ocbp='opencode --auto'
alias ccbp='claude --dangerously-skip-permissions'
alias gkbp='grok --always-approve'
alias kmbp='kimi --auto'
alias qdbp='qodercn --dangerously-skip-permissions'
alias dvbp='devin --permission-mode Bypass'

# DeepSeek harness
alias dsh='npx --prefer-online @deepseek-ai/dsh@latest'
alias dshw='npx --prefer-online @deepseek-ai/dsh@latest web'
alias dsht='npx --prefer-online @deepseek-ai/dsh@latest --profile dsh-tui'
