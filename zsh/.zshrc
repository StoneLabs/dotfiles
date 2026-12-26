# allow zprof for performance loggin
zmodload zsh/zprof

# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:/usr/local/bin:$PATH

# Path to your oh-my-zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time oh-my-zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="norm" # set by `omz`

# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in $ZSH/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment one of the following lines to change the auto-update behavior
# zstyle ':omz:update' mode disabled  # disable automatic updates
# zstyle ':omz:update' mode auto      # update automatically without asking
zstyle ':omz:update' mode reminder  # just remind me to update when it's time

#
# Uncomment the following line to change how often to auto-update (in days).
zstyle ':omz:update' frequency 7

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# You can also set it to another string to have that shown instead of the default red dots.
# e.g. COMPLETION_WAITING_DOTS="%F{yellow}waiting...%f"
# Caution: this setting can cause issues with multiline prompts in zsh < 5.7.1 (see #5765)
COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(
    git
    zsh-uv-env
    virtualenv)

source $ZSH/oh-my-zsh.sh

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='mvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch x86_64"

# Set personal aliases, overriding those provided by oh-my-zsh libs,
# plugins, and themes. Aliases can be placed here, though oh-my-zsh
# users are encouraged to define aliases within the ZSH_CUSTOM folder.
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"
alias cat=bat
alias icat="kitten icat"
alias ls=eza
alias n=nvim
alias nvim-streammode="NVIM_PRIVATE=1 nvim"
alias r=ranger
alias ftpdhere="python -m pyftpdlib"

export EDITOR=nvim;

#export WORKON_HOME=~/.virtualenvs
source /usr/bin/virtualenvwrapper_lazy.sh

# Added by LM Studio CLI (lms)
export PATH="$PATH:$HOME/.cache/lm-studio/bin"
export PATH=$PATH:$HOME/go/bin

# Set ssh agent socket
export SSH_AUTH_SOCK="${XDG_RUNTIME_DIR}/ssh-agent.socket"

white() {
    # Save the current terminal settings
    original_stty=$(stty -g)
    
    # Set the entire console to white background and black text
    echo -ne '\e[47m\e[30m\e[2J\e[H\e[?25l'
    
    # Wait for Enter key
    read -s
    
    # Reset terminal to default
    echo -ne '\e[0m\e[2J\e[H\e[?25h'
    
    # Restore terminal settings
    stty "$original_stty"
}

show_window_info() {
  sleep 5
  local info
  info=$(swaymsg -t get_tree | jq -r '
    .. | objects | select(.focused == true) |
    "app_id:      \(.app_id // "—")
class:       \(.window_properties.class // "—")
instance:    \(.window_properties.instance // "—")
title:       \(.name // "—")
shell:       \(.shell // "—")
window_role: \(.window_properties.window_role // "—")
window_type: \(.window_properties.window_type // "—")
pid:         \(.pid // "—")
floating:    \(if .type == "floating_con" then "yes" else "no" end)
"')

  if [[ -z "$info" ]]; then
    info="No focused window found."
  fi

  rofi -e "$info" -theme-str 'window {width: 500px;}'
}

say() {
    printf "\e]66;s=3;%s\a\n\n\n" "$*"
}
alias s=say

xdg-mime default firefox.desktop x-scheme-handler/https x-scheme-handler/http
xdg-mime default libreoffice-writer.desktop application/vnd.openxmlformats-officedocument.wordprocessingml.document

# eval "$(uv generate-shell-completion zsh)"


alias tracefiles="strace -e trace=open,openat -f "

# Virtual second screen over Tailscale: secondscreen on|off|status
alias secondscreen="$HOME/.local/bin/secondscreen"

# Private, machine-local settings (untracked)
[[ -f ~/.zshrc.local ]] && source ~/.zshrc.local
