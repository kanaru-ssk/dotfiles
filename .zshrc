export PROMPT="%F{green}$ %f"

eval "$(/opt/homebrew/bin/brew shellenv)"
eval "$(mise activate zsh)"

export PATH="${HOME}/.local/bin:$PATH"
export PATH="$HOME/.moon/bin:$PATH"

# Zed（拡張機能の自動インストール）は .npmrc の min-release-age を見ず before だけを見るため、同じ 3 日を before として渡す
export npm_config_before="$(date -u -v-3d +%Y-%m-%dT%H:%M:%SZ)"

# ------------------------------
# Custom local files
# ------------------------------
if [[ -f ${HOME}/.zshrc.local ]]; then
  source ${HOME}/.zshrc.local
fi
