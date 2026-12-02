# filename: environment.bash
# :: Here I set my environment variables ::
# :: Ulvican Kahya aka ulville 2026 ::

# Here we set our environment variables
# Variables set here are exported. Which means they are accessible
# by all the programs running on the system. For bash specific settings
# look at: ~/.bashrc.d/settings.bash

# General environment variables

# Set EDITOR to vi/vim/nvim

command -v vi &>/dev/null &&
    EDITOR=vi
command -v vim &>/dev/null &&
    EDITOR=vim
command -v nvim &>/dev/null &&
    EDITOR=nvim
export EDITOR


# `man` specific environment variables

export MANROFFOPT="-c"
export MANPAGER='less'


# `less` color support. *for man pages specifically*

export LESS_TERMCAP_mb=$'\e[5m'
export LESS_TERMCAP_md=$'\e[1m\e[38;2;255;150;0m'
export LESS_TERMCAP_me=$'\e[0m'
export LESS_TERMCAP_ue=$'\e[0m'
export LESS_TERMCAP_us=$'\e[4m\e[38;2;12;180;255m'
export LESS_TERMCAP_mr=$'\e[7m'
export LESS_TERMCAP_mh=$'\e[2m'

# I don't use these ones but included for future reference
# export LESS_TERMCAP_se=$'\e[0m'
# export LESS_TERMCAP_so=$'\e[1;33;44m'
# export LESS_TERMCAP_ZN=$'\e[74m'
# export LESS_TERMCAP_ZV=$'\e[75m'
# export LESS_TERMCAP_ZO=$'\e[73m'
# export LESS_TERMCAP_ZW=$'\e[75m'


# Set SSH auth socket explicitly in termux

[[ -n "$TERMUX_VERSION" ]] &&
    export SSH_AUTH_SOCK="$PREFIX/var/run/ssh-agent.socket"

# Some custom environment variables I use
NOTE_DIR="$HOME/Notes"
[[ -n "$TERMUX_VERSION" ]] &&
    NOTE_DIR="$HOME/storage/shared/Notes"
export NOTE_DIR

USER_SCRIPTS_DIR="$HOME/Scripts"
[[ -n "$TERMUX_VERSION" ]] &&
    USER_SCRIPTS_DIR="$HOME/scripts"
export USER_SCRIPTS_DIR

export BASH_LIB_DIR="$USER_SCRIPTS_DIR/lib"


# On Windows MSYS2 Bash (Git Bash) allow creating symlinks
if [[ "$OS" == "Windows_NT" ]]; then
    export MSYS=winsymlinks:nativestrict
fi

