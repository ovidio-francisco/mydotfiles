#                   __        _               
#                  / /_______| |__  _ __ ___  
#            /\/| / /|_  / __| '_ \| '__/ __| 
#           |/\/ / /_ / /\__ \ | | | | | (__  
#               /_/(_)___|___/_| |_|_|  \___| 
#




# ----------- [ Some configs ] -----------

OS="$(uname -s)"

case "$OS" in 
	Linux*) IS_LINUX=true; IS_MAC=false ;;
	Darwin*) IS_LINUX=false; IS_MAC=true ;;
	*) IS_LINUX=false/ IS_MAC=false ;;
esac


CASE_SENSITIVE="true"
NULLCMD=:
READNULLCMD=cat

set -o noclobber     # prevents ovewriting files by redirection
unsetopt AUTO_CD     # no auto_cd
stty -ixon           # disable the <ctrl-s>
stty -echoctl        # prevents print ^C

# avoid the annoying bold slash (/) after a directory name
zle_highlight=(region:standout special:standout suffix:none isearch:underline)




# ------------- [ Exports ] --------------

export RANGER_LOAD_DEFAULT_RC=FALSE
export EDITOR="nvim"
export MANPAGER='less -s -M +Gg'

export COMMANDS="~/Storage/.scripts/i3"
export COMMANDS="$HOME/Storage/.scripts/i3"

export ZSH="$HOME/.oh-my-zsh" 
ZSH_THEME="ojf3"
source $ZSH/oh-my-zsh.sh

export PATH="$HOME/bin:$PATH"
export PATH="/snap/bin:$PATH"
# Detecta o JAVA_HOME automaticamente a partir do 'java' no PATH
export JAVA_HOME="$(dirname "$(dirname "$(readlink -f "$(command -v java)")")")"
export PATH=$JAVA_HOME/bin:$PATH


export LESS_TERMCAP_mb=$(tput bold; tput setaf 2)                 # green
export LESS_TERMCAP_md=$(tput bold; tput setaf 6)                 # cyan
export LESS_TERMCAP_me=$(tput sgr0)
export LESS_TERMCAP_so=$(tput bold; tput setaf 7; tput setab 4)   # yellow on blue
export LESS_TERMCAP_se=$(tput rmso; tput sgr0)
export LESS_TERMCAP_us=$(tput smul; tput bold; tput setaf 7)      # white
export LESS_TERMCAP_ue=$(tput rmul; tput sgr0)
export LESS_TERMCAP_mr=$(tput rev)
export LESS_TERMCAP_mh=$(tput dim)
export LESS_TERMCAP_ZN=$(tput ssubm)
export LESS_TERMCAP_ZV=$(tput rsubm)
export LESS_TERMCAP_ZO=$(tput ssupm)
export LESS_TERMCAP_ZW=$(tput rsupm)
export GROFF_NO_SGR=1                            # For Konsole and Gnome-terminal
# export LESS_TERMCAP_so=$(tput bold; tput setaf 3; tput setab 4) # yellow on blue


# Changes de ls output style for some directories 
# like the ones created on Windows. See dircolors tool.  
export LS_COLORS='ow=38;5;166:di=01;34:';  




# ------------- [ Aliases ] --------------


if $IS_LINUX; then
	alias ll='ls -gohX --group-directories-first'
	alias Ll='ls -gohXL'
	alias lh='ls -Ad .*' # list the hidden
	alias ld='ls -A | grep "^\."'
elif $IS_MAC; then
	alias ll='ls -loh'
	export PATH="/usr/local/opt/trash-cli/bin:$PATH"
fi


alias top=btop
alias d="dysk '-c label+type+size+used+free+use+free_percent+mount'"
alias uptime='echo "$(command uptime -p) since $(command uptime -s)"'
alias up='echo "$(command uptime -p) since $(command uptime -s)"'
alias lsblk='lsblk -T -o NAME,MOUNTPOINT,LABEL,SIZE,fsused,FSUSE% --filter "SIZE > 1G"'
alias term='echo -e "Term = $TERM"'
alias so='source ~/.zshrc'
alias rm='echo "Don''t use this shit! Try trash instead."'
alias mv='mv -iv'
alias cp='cp -iv'

alias t='true && clear -x'

alias gitdot='/usr/bin/git --git-dir=$HOME/.dotfiles.git/ --work-tree=$HOME'
alias gitdotadd="gitdot add -p"
alias giti3='/usr/bin/git --git-dir=$HOME/.i3setup/ --work-tree=$HOME/.config'
alias 'gitdot add .'="echo don't use add . in a bare repository"


alias n='nvim -O'
alias v='vim -O'
alias nvim='nvim -O'
alias vim='vim -O'
alias .vimrc='vim ~/.vimrc'
alias .zshrc='vim ~/.zshrc'
alias .i3='vim ~/.config/i3/config'
alias .sway='vim ~/.config/sway/config'
alias .hypr='cd ~/.config/hypr/ && nvim hyprland.lua'
alias .waybar='cd ~/.config/waybar/ && nvim config.jsonc'
alias .blocks='vim ~/.config/i3blocks/config'


alias rg='urxvt -e ranger'

alias grep='grep --color=auto -i'
alias ping='ping 8.8.8.8 -c5'

# alias o='xdg-open' 

alias ..='cd ..' 
alias ~='cd ~' 
alias -1='cd -1' 
alias -2='cd -2' 
alias -3='cd -3' 
alias -4='cd -4' 

alias tmp='cd /tmp'

# FZF_COMMAND='/usr/bin/fzf --preview="cat {}"'
# FZF_COMMAND=(/usr/bin/fzf --preview='cat {}')
FZF_COMMAND=(
  /usr/bin/fzf
  --preview 'bat --color=always --style=numbers --paging=never -- {}'
)


alias ff='"${FZF_COMMAND[@]}"'
alias fzf='fzs'  # fzs = fzf with initial Search


# alias fvim='"${FZF_COMMAND[@]}" -m --print0 | xargs -0 -r sh -c '\''vim -- "$@" < /dev/tty'\'' sh'
# alias fnvim='"${FZF_COMMAND[@]}" -m --print0 | xargs -0 -r sh -c '\''nvim -- "$@" < /dev/tty'\'' sh'

alias fvim='fuzzy_vim'
alias fnvim='fuzzy_nvim'
alias fcd='fuzzy_cd'

alias g1='cd $(~/bin/g 1)'
alias g2='cd $(~/bin/g 2)'
alias g3='cd $(~/bin/g 3)'
alias g4='cd $(~/bin/g 4)'
alias g5='cd $(~/bin/g 5)'
alias g6='cd $(~/bin/g 6)'
alias g7='cd $(~/bin/g 7)'
alias g8='cd $(~/bin/g 8)'
alias g9='cd $(~/bin/g 9)'


alias dirs='dirs -v'


alias cmatrix='cmatrix -b' 
alias hl='highlight'

alias gs='git status'
alias last-commit='git --no-pager log -1 --oneline'
alias gitlog-1='git --no-pager log -1 --oneline'


alias agenda='~/.local/bin/calcurseQ | hi'

alias path='realpath'
alias p='realpath'

alias cal='ncal -C3'

alias sizeof='du -sh'





# ------------ [ functions ] -------------

fuzzy_vim()  { "${FZF_COMMAND[@]}" -m --print0 --query="$*" | xargs -0 -r sh -c  'vim -- "$@" < /dev/tty' sh }
fuzzy_nvim() { "${FZF_COMMAND[@]}" -m --print0 --query="$*" | xargs -0 -r sh -c 'nvim -- "$@" < /dev/tty' sh }

fuzzy_cd() {
  local dir
  dir=$("${FZF_COMMAND[@]}" --walker=dir)
  [[ -n $dir ]] && builtin cd -- "$dir"
}


# fuzzy finder with initial Search
fzs() {
  if (( $# )); then
    "${FZF_COMMAND[@]}" --query="$*"
  else
    "${FZF_COMMAND[@]}"
  fi
}


copy_path() {
	printf '%s' "$(realpath -- "$1")" | wl-copy
}


js() {
	javac 
}

o() {
  for f in "$@"; do
    setsid -f xdg-open "$f" >/dev/null # 2>&1
  done
}


g() { cd -- "$(. "$HOME/bin/g" "$@")" }

m() {
	if [ -z "$1" ]; then
		echo "Please provide the directory name or its path\n"
		return 1
	fi 

	mkdir -p "$1" && cd "$1"

	retVal=$?
	if [ $retVal -ne 0 ]; then
		echo "Faiô !";
	fi
}


# hi() {
  # sed -E "s/($1)/\x1b[1;31m\1\x1b[0m/gI"
# }

# --------------- widgets ----------------

clear_widget() {
	# BUFFER="true && clear -x"
	BUFFER="clear -x"
	CURSOR=$#BUFFER
	zle accept-line
	# zle clear-screen
}
zle -N clear_widget

bindkey -M emacs "^[n" clear_widget



# --------------- Fixies ----------------

# Removes Shift+tab when there is no command before,
# but keep is as reverse menu complete

shift_tab_complete() {
    # Do nothing on an empty line
    if [[ -z "${BUFFER//[[:space:]]/}" ]]; then
        return
    fi

    zle reverse-menu-complete
}

zle -N shift_tab_complete

# Normal command-line mode
bindkey '^[[Z' shift_tab_complete

# While the completion menu is visible,
# use the REAL zsh widget directly.
zmodload -i zsh/complist
bindkey -M menuselect '^[[Z' reverse-menu-complete



# -------------- [ Inits ] ---------------



# Colors the files and directories on tab completion
zstyle ':completion:*' list-colors $LS_COLORS



# Set up fzf key bindings and fuzzy completion
# eval "$(fzf --zsh)"
eval "$(/usr/bin/fzf --zsh)"

# 7 Amazing CLI Tools You Need To Try
# https://www.youtube.com/watch?v=mmqDYw9C30I

#                      _
#              _______| |__  _ __ ___
#             |_  / __| '_ \| '__/ __|
#            _ / /\__ \ | | | | | (__
#           (_)___|___/_| |_|_|  \___|
#


# bindkey -r "^[[Z"    # disable the shift tab




