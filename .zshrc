### Added by Zinit's installer
if [[ ! -f $HOME/.local/share/zinit/zinit.git/zinit.zsh ]]; then
    print -P "%F{33} %F{220}Installing %F{33}ZDHARMA-CONTINUUM%F{220} Initiative Plugin Manager (%F{33}zdharma-continuum/zinit%F{220})…%f"
    command mkdir -p "$HOME/.local/share/zinit" && command chmod g-rwX "$HOME/.local/share/zinit"
    command git clone https://github.com/zdharma-continuum/zinit "$HOME/.local/share/zinit/zinit.git" && \
        print -P "%F{33} %F{34}Installation successful.%f%b" || \
        print -P "%F{160} The clone has failed.%f%b"
fi

source "$HOME/.local/share/zinit/zinit.git/zinit.zsh"
autoload -Uz _zinit
(( ${+_comps} )) && _comps[zinit]=_zinit

# Load a few important annexes, without Turbo
# (this is currently required for annexes)
zinit light-mode for \
    zdharma-continuum/zinit-annex-as-monitor \
    zdharma-continuum/zinit-annex-bin-gem-node \
    zdharma-continuum/zinit-annex-patch-dl \
    zdharma-continuum/zinit-annex-rust

### End of Zinit's installer chunk

# History
HISTFILE=~/.histfile
HISTSIZE=5000
SAVEHIST=5000
setopt EXTENDED_HISTORY
setopt HIST_EXPIRE_DUPS_FIRST
setopt SHARE_HISTORY

# Prompt
export VIRTUAL_ENV_DISABLE_PROMPT=1
autoload -U colors && colors
unsetopt PROMPT_SP
autoload -Uz compinit promptinit
zinit ice wait lucid
autoload -Uz vcs_info
precmd() { vcs_info }

zstyle ':vcs_info:git:*' formats '%F{242}%b%f '
setopt PROMPT_SUBST

venv_info() {
  [[ -n "$VIRTUAL_ENV" ]] && echo "%F{green}(${VIRTUAL_ENV:t})%f "
}
PROMPT='$(venv_info)%F{blue}%~%f ${vcs_info_msg_0_}%F{cyan}%m%f %(?.%F{white}.%F{red})%%%f '

apply_hl_styles() {
typeset -gA ZSH_HIGHLIGHT_STYLES
ZSH_HIGHLIGHT_STYLES[builtin]='fg=white'
ZSH_HIGHLIGHT_STYLES[noglob]='fg=white'
ZSH_HIGHLIGHT_STYLES[command]='fg=white'
ZSH_HIGHLIGHT_STYLES[precommand]='fg=white'
ZSH_HIGHLIGHT_STYLES[alias]='fg=white'
ZSH_HIGHLIGHT_STYLES[global-alias]='fg=white'
ZSH_HIGHLIGHT_STYLES[function]='fg=white'
ZSH_HIGHLIGHT_STYLES[path]='fg=cyan,underline'
ZSH_HIGHLIGHT_STYLES[globbing]='fg=cyan'
ZSH_HIGHLIGHT_STYLES[default]='fg=cyan'
ZSH_HIGHLIGHT_STYLES[single-hyphen-option]='fg=cyan'
ZSH_HIGHLIGHT_STYLES[double-hyphen-option]='fg=cyan'
ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=red'
}

# Zinit load
zinit ice wait'0a' lucid blockf
zinit light zsh-users/zsh-completions

zinit ice wait'0b' lucid nocd atload"_zsh_autosuggest_start"
zinit light zsh-users/zsh-autosuggestions

zinit ice wait'0c' lucid nocd atinit"zpcompinit; zpcdreplay" atload"apply_hl_styles"
zinit light zsh-users/zsh-syntax-highlighting

zinit light unixorn/fzf-zsh-plugin
source <(fzf --zsh)

zinit ice wait'1' lucid
zinit for \
    cmake \
  @thewtex/tmux-mem-cpu-load

zmodload zsh/complist
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'

# Binds
bindkey '^[[1;5D' backward-word
bindkey '^[[1;5C' forward-word

# Aliases
alias tldr="tldr --color off"
alias vim="nvim"
alias poweroff="doas /sbin/poweroff"
alias reboot="doas /sbin/reboot"    # these 2 only for openrc
alias cc="clang" # i use alpine yaknow
