# History
HISTFILE=~/.histfile
HISTSIZE=1000
SAVEHIST=1000

# Setup
# autoload -Uz compinit
# if [[ -n ${ZDOTDIR:-$HOME}/.zcompdump(#qN.mh+24) ]]; then
#   compinit
# else
#   compinit -C
# fi
source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh
# source /usr/share/zsh/vendor-completions/_tmuxinator
eval "$(zoxide init zsh)"
eval "$(starship init zsh)"
eval "$(direnv hook zsh)"
[ -f /opt/miniconda3/etc/profile.d/conda.sh ] && source /opt/miniconda3/etc/profile.d/conda.sh
fpath=(/usr/share/zsh/vendor-completions /usr/share/zsh/site-functions $fpath)
source "$HOME/.env"

# Bindings
bindkey '^P' history-beginning-search-backward
bindkey '^N' history-beginning-search-forward
bindkey '^F' autosuggest-accept
bindkey '^A' beginning-of-line

# Color outputs
alias ls='ls --color=auto'
alias grep='grep --color=auto'
alias ip='ip -color=auto'
alias diff='diff --color=auto'
alias ncdu='ncdu --color dark'

# Aliases
alias svim='sudo nvim'
alias rcp="rsync -avh --progress"
alias rat="bat -pP"
alias mux="tmuxinator start"
alias myip='curl -s -H "Authorization: Bearer $IPINFO" https://api.ipinfo.io/lite/me | jq -r "\"IP: \(.ip)\nISP: \(.as_name)\nLocation: \(.continent), \(.country)\" "'
alias bw="flatpak run --command=bw com.bitwarden.desktop"
alias termdown="uv run --project ~/.local/share/python-sandbox termdown -f big"
alias tavily-usage='KEY=$(python3 -c "import json; print(json.load(open(\"/home/alex/.pi/agent/web-search.json\"))[\"tavilyApiKey\"])"); curl -s -X GET "https://api.tavily.com/usage" -H "Authorization: Bearer $KEY" | jq'

# Functions
function docksh() {
    sudo docker exec -it $1 /bin/bash
}
function say() {
  if [ $# -eq 0 ]; then
    read -r "input?> "
    echo -n "$input" | aichat
  else
    echo -n "$*" | aichat
  fi
}
function plz() {
  if [ $# -eq 0 ]; then
    read -r "input?> "
    echo -n "$input" | aichat -e
  else
    echo -n "$*" | aichat -e
  fi
}
function y() {
	local tmp cwd; tmp="$(mktemp -t "yazi-cwd.XXXXXX")"
	command yazi "$@" --cwd-file="$tmp"
	IFS= read -r -d '' cwd < "$tmp"
	[ "$cwd" != "$PWD" ] && [ -d "$cwd" ] && builtin cd -- "$cwd" || builtin true
	command rm -f -- "$tmp"
}

# Variables
export TERM="xterm-256color"
export EDITOR="nvim"
export VISUAL="nvim"
export SHELL=/bin/zsh
export PATH="$PATH:/opt/zig:/opt/llama-cpp:$HOME/.cargo/bin:$HOME/.local/share/scripts:$HOME/.local/share/flatpak/exports/bin:/var/lib/flatpak/exports/bin:$HOME/.local/bin:$HOME/.pi/agent/bin"
export XDG_DATA_DIRS="$XDG_DATA_DIRS:$HOME/.local/share/flatpak/exports/share:/var/lib/flatpak/exports/share:$HOME/.local/share/icons"
export DIRENV_LOG_FORMAT=""
export https_proxy=http://127.0.0.1:7897 http_proxy=http://127.0.0.1:7897 all_proxy=socks5://127.0.0.1:7897
export PODMAN_COMPOSE_WARNING_LOGS=0

# Options
setopt EXTENDED_HISTORY
setopt HIST_EXPIRE_DUPS_FIRST
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_IGNORE_SPACE
setopt HIST_FIND_NO_DUPS
setopt HIST_SAVE_NO_DUPS
setopt HIST_BEEP
unsetopt BEEP

. "$HOME/.local/bin/env"
