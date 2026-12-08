_dotfiles_setup_git_bash() {
  export PROJS="${PROJS:-/d/Projects/}"
}

_dotfiles_setup_default() {
  export PROJS="${PROJS:-$HOME/Projects/}"
}

if [ -n "${MSYSTEM:-}" ]; then
  _dotfiles_setup_git_bash
else
  _dotfiles_setup_default
fi
unset -f _dotfiles_setup_git_bash _dotfiles_setup_default

# Example: export https_proxy=http://127.0.0.1:7897 http_proxy=http://127.0.0.1:7897 all_proxy=socks5://127.0.0.1:7897
if [ "${http_proxy+x}" ]; then
  export HTTP_PROXY="$http_proxy"
fi
if [ "${https_proxy+x}" ]; then
  export HTTPS_PROXY="$https_proxy"
fi
export no_proxy='localhost,127.0.0.1,::1,10.0.0.0/8,192.168.0.0/16,deepseek.com,xiaomimimo.com'
export NO_PROXY="$no_proxy"
