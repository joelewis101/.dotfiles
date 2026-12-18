
eval "$(starship init zsh)"
source $(brew --prefix)/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh


alias r="arf"
export ARF_CONFIG=/Users/joseph.lewis/.config/arf/arf.toml
alias mux="tmuxinator"
export EDITOR=nvim
# man pages with nvim
export MANPAGER='nvim +Man!'
export MANWIDTH=999
export MSMTPQ_LOG=~/.msmptq_log/msmptq_log
export MSMTP=/opt/homebrew/bin/msmtp

# vim mode
bindkey -v

# setup fzf# setup fzf# setup fzf
source <(fzf --zsh)
export FZF_DEFAULT_OPTS="
--layout=reverse
--info=inline
--height=40%
--multi
--preview-window=:hidden
--bind '?:toggle-preview'
--preview 'cat {}'
"
export FZF_DEFAULT_COMMAND='find .'

# aliases

alias ls='ls -G'
alias lsa='ls -alh'
alias md='mkdir -p'

alias gs='git status'
alias ga='git add'
alias gc='git commit'

alias proj="cd ~/projects"
alias docs="cd ~/Documents"

# joes scripts
export PATH="/Users/joseph.lewis/scripts:$PATH"

# fix <C-o> mutt
stty discard undef

# yazi cd
function ycd() {
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
	command yazi "$@" --cwd-file="$tmp"
	IFS= read -r -d '' cwd < "$tmp"
	[ "$cwd" != "$PWD" ] && [ -d "$cwd" ] && builtin cd -- "$cwd"
	command rm -f -- "$tmp"
}

# >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !!
__conda_setup="$('/opt/miniconda3/bin/conda' 'shell.zsh' 'hook' 2> /dev/null)"
if [ $? -eq 0 ]; then
    eval "$__conda_setup"
else
    if [ -f "/opt/miniconda3/etc/profile.d/conda.sh" ]; then
        . "/opt/miniconda3/etc/profile.d/conda.sh"
    else
        export PATH="/opt/miniconda3/bin:$PATH"
    fi
fi
unset __conda_setup
# <<< conda initialize <<<

