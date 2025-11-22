# source /usr/share/cachyos-zsh-config/cachyos-config.zsh

HISTFILE=~/.histfile
HISTSIZE=1000000
SAVEHIST=10000000
unsetopt beep
bindkey -v

# Search history based on prefix
autoload -U history-search-end
zle -N history-beginning-search-backward-end history-search-end
zle -N history-beginning-search-forward-end history-search-end
bindkey "^[[A" history-beginning-search-backward-end
bindkey "^[[B" history-beginning-search-forward-end

# Ctrl-backspace and Ctrl-delete
bindkey '^H' backward-kill-word
bindkey '5~' kill-word

# Ctrl-left and Ctrl-right
bindkey "^[[1;5C" forward-word
bindkey "^[[1;5D" backward-word

# Home and end keys on Linux (press Ctrl+V before key to grab keycode)
bindkey '^[[H' beginning-of-line
bindkey '^[[F' end-of-line

# Prompt
PS1="$ "

# Fzf for history
source /usr/share/fzf/key-bindings.zsh
source /usr/share/fzf/completion.zsh

# From: https://mjones44.medium.com/storing-dotfiles-in-a-git-repository-53f765c0005d
# To change the root of the git folder to be the parent (home) folder
# Run `git-dotflies config --local status.showUntrackedFiles no`
alias git-dotfiles="git --git-dir=$HOME/.dotfiles-git --work-tree=$HOME"
