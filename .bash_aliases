[ -f ~/.fzf.bash ] && source ~/.fzf.bash

# enable tab autocompletions for git things like branches
if [ -f ~/.git-completion.bash ]; then
	. ~/.git-completion.bash
fi
# test -f ~/.git-completion.bash && . $_  # same as above but one line

# enable custom prompt with git info
if [ -f ~/.git-prompt.sh ]; then
	. ~/.git-prompt.sh
fi

export BAT_THEME="Dracula"
# Prepend, so the tools setup.sh installs locally take precedence over older
# system-wide copies in /usr/bin, /usr/local/bin and /snap/bin.
export PATH="$HOME/.local/bin:$PATH"
export FZF_DEFAULT_COMMAND='rg --files --no-ignore --hidden --follow -g "!{.git,output,node_modules,*.swp,dist,*.coffee}/*" 2> /dev/null'
export FZF_ALT_C_COMMAND='bfs -type d -nohidden -exclude -name "Music" -exclude -name "Drive"'
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_DEFAULT_OPTS='--bind J:down,K:up --reverse --ansi --multi --preview "bat --style=numbers --color=always --line-range :500 {}"'

# export PYTHONPATH="${PYTHONPATH}:/home/rbell/miniconda3/lib/python3.8/site-packages/"
# export PYTHONPATH=/usr/local/lib/python3/dist-packages

# this is useful when using virtualenv for python
export WORKON_HOME=~/virtualenvs
function workon {
	source "$WORKON_HOME/$1/bin/activate"
}

#custom command prompt
export GIT_PS1_SHOWDIRTYSTATE=1
export GIT_PS1_SHOWSTASHSTATE=1
export GIT_PS1_SHOWCOLORHINTS=1
eval "$(starship init bash)"

# DISPLAY / XAUTHORITY: live VNC session, else WSLg :0. See ~/.display.sh.
if [ -f ~/.display.sh ]; then
	. ~/.display.sh
fi

# Unlock the SSH key once per login session. The systemd --user ssh-agent
# holds the key for as long as the session lives, so this prompts in the
# first terminal and is a no-op in every later one. GNOME has the autostart
# .desktop for this; WSL has no session manager that runs it, hence here.
# Interactive shells with a terminal only, so scripts and editor shells are
# never blocked on a passphrase prompt.
case $- in
*i*)
	if [ -t 0 ] && [ -x ~/.local/bin/ssh-add-session ]; then
		~/.local/bin/ssh-add-session
	fi
	;;
esac

# Bash aliases
alias setbuffs='sudo sysctl -w net.core.rmem_max=33554432;sudo sysctl -w net.core.wmem_max=33554432;sudo sysctl -w net.core.wmem_default=33554432;sudo sysctl -w net.core.rmem_default=33554432'
alias setethtool='sudo ethtool -G enp181s0f0 tx 4096 rx 4096;sudo ethtool -G enp181s0f1 tx 4096 rx 4096'
alias duh='du -hd 1'
alias rsync='rsync -ah --info=progress2'
alias vim='nvim'
alias vi='vim'
alias cat='bat'

# Git aliases
alias glog='git log --oneline --graph --format="%C(yellow)%h %C(blue)%an %C(green)%ad %C(bold red)%d %C(reset)%s" --date=format:"%m/%d/%y %H:%M:%S"'
alias gsub='git submodule update --init --recursive'
alias gs='git status'
alias gdiff='git difftool -t vimdiff -y'
alias gd='git diff'

# lazygit: `lg` lets Lazygit change the shell's directory on quit, so after
# switching to a worktree in Lazygit the terminal follows it. Shift+Q quits
# without changing directory. A shell that still holds an old `lg` alias would
# expand it while reading the definition below, so drop it first.
unalias lg 2>/dev/null
lg() {
    export LAZYGIT_NEW_DIR_FILE=~/.lazygit/newdir

    command lazygit "$@"

    if [ -f "$LAZYGIT_NEW_DIR_FILE" ]; then
        cd "$(cat "$LAZYGIT_NEW_DIR_FILE")" || true
        rm -f "$LAZYGIT_NEW_DIR_FILE" > /dev/null
    fi
}
