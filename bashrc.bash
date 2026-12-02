# filename: .bashrc
# Ulvican Kahya aka ulville 2021
# Last edited: 01.12.2026


# SOURCE GLOBAL DEFINITIONS ::::::::::::::::::::::::::::::::::::::::::::::::::::

if [ -f /etc/bashrc ]; then
    . /etc/bashrc
fi


# USER SPECIFIC ALIASES AND FUNCTIONS ::::::::::::::::::::::::::::::::::::::::::

if [ -d ~/.bashrc.d ]; then
    for rc in ~/.bashrc.d/*; do
        if [ -f "$rc" ]; then
            . "$rc"
        fi
    done
fi
unset rc


# ADD `~/bin` AND `~/.local/bin` DIRECTORIES TO THE PATH :::::::::::::::::::::::

# TODO: Create path adder functions in .bashrc.d and use them instead.
#       Can be stolen from fedora's global rc scripts or ysap dotfiles

if ! [[ "$PATH" =~ "$HOME/bin:" ]]; then
    PATH="$HOME/bin:$PATH"
fi
if ! [[ "$PATH" =~ "$HOME/.local/bin:" ]]; then
    PATH="$HOME/.local/bin:$PATH"
fi
export PATH


# SET THIS SO bash_profile FILE DOESN'T DOUBLE SOURCE IT :::::::::::::::::::::::

DOT_BASHRC_SOURCED=Y


# IF NOT AN INTERACTIVE SHELL DON'T GO ANY FURTHER /!\ :::::::::::::::::::::::::

[[ $- == *i* ]] || return


# PS1 BASH PROMPT ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::

init_bash_prompt() {
    # Define PS1 colors
    local Red='\[\033[00;31m\]';  local Grn='\[\033[00;32m\]'
    local Yel='\[\033[00;33m\]';  local Blu='\[\033[00;34m\]'
    local Mag='\[\033[00;35m\]';  local Cyn='\[\033[00;36m\]'

    local BRed='\[\033[01;31m\]'; local BGrn='\[\033[01;32m\]'
    local BYel='\[\033[01;33m\]'; local BBlu='\[\033[01;34m\]'
    local BMag='\[\033[01;35m\]'; local BCyn='\[\033[01;36m\]'

    local Wht='\[\033[00;37m\]';  local BWht='\[\033[01;37m\]'
    local Res='\[\033[00m\]';     local BRes='\[\033[01;00m\]'

    if [[ ${EUID} == 0 ]] ; then
        # Root/sudo user prompt - I don't know if this ever gets used -
        PS1=$BRed'[\h'$BCyn' \W'$BRed']\$'$Res' '
        return
    fi

    local git_ps1_cmd=''

    if [[ -n "$GIT_PROMPT_ENABLED" && "$GIT_PROMPT_ENABLED" != "0" ]]; then
        if [[ -f /usr/share/git-core/contrib/completion/git-prompt.sh ]]; then
            . /usr/share/git-core/contrib/completion/git-prompt.sh
        fi
        GIT_PS1_SHOWDIRTYSTATE=1;     GIT_PS1_SHOWSTASHSTATE=1
        GIT_PS1_SHOWUNTRACKEDFILES=1; GIT_PS1_SHOWUPSTREAM="auto"

        git_ps1_cmd='$(__git_ps1 " :: %s")'
    fi


    if [[ -n "$TERMUX_VERSION" ]]; then
        # Termux prompt
        PS1=$BRed'┌['$BWht'》'$BBlu'\W'$BRed']-('$Blu'\A'$git_ps1_cmd
        PS1+=$BRed')\n'$BRed'└─'$BWht'\$'$Res' '

    else
        # Normal user prompt
        PS1=$BRed'┌['$BGrn'\u'$Yel'@'$BBlu'\h'$BMag':'$BCyn'\W'$BRed']-('
        PS1+=$Cyn'\A'$git_ps1_cmd$BRed')\n'$BRed'└─'$BRes'\$'$Res' '

    fi
}

if [[ "$OS" != "Windows_NT" ]]; then # on windows bash use default prompt. cute
    init_bash_prompt
fi


# TERM DEPENDENT OPTIONS :::::::::::::::::::::::::::::::::::::::::::::::::::::::

# Default options *normal graphical terminal emulator*
_ShowBanner=true
_BannerArgs=("-c" "ulvican/10")
_BannerCmd="fastfetch"
export BAT_THEME= #"Catppuccin Mocha"

# Overwrites for other terminal types
if [[ $TERM == "linux" ]]; then
    _BannerArgs=()
fi
if [[ $TERM_PROGRAM == "vscode" ]] || [[ -n "$NVIM" ]] || [[ -n "$VIM" ]]; then
    _ShowBanner=false
fi
if [[ -n "$TERMUX_VERSION" ]]; then
    termux_banner() {
        figlet -c -t -f slant ">_ Termux" | lolcat
        figlet -c -t -f slant ">_ Termux" | lolcat
        figlet -c -t -f slant ">_ Termux" | lolcat
    }
    _BannerCmd="termux_banner"
fi
if [[ "$OS" == "Windows_NT" ]]; then
    _BannerArgs=()
fi


# SHELL SESSION BANNER DEPENDING ON THE TERMINAL TYPE ::::::::::::::::::::::::::

if $_ShowBanner; then
    $_BannerCmd "${_BannerArgs[@]}"
fi
unset _BannerArgs
unset _ShowBanner
unset _BannerCmd
unset -f termux_banner


# SHOW HOW MANY DAYS YOU HAVE SURVIVED IN THIS LIFE ::::::::::::::::::::::::::::

export DIL_BIRTHDAY="19940101"
# TODO: Make it a function in .bashrc.d
if [[ -x $USER_SCRIPTS_DIR/days-in-life ]]; then
    $USER_SCRIPTS_DIR/days-in-life -m
fi

# ON WINDOWS BASH UNIXIFY PATHS ::::::::::::::::::::::::::::::::::::::::::::::::

if [[ "$OS" == "Windows_NT" ]]; then
    NOTE_DIR="$(cygpath -u $NOTE_DIR)"
fi


# THESE ARE ADDED BY OTHER PROGRAMS WITHOUT MY CONSENT... ::::::::::::::::::::::

if [[ -f "$HOME/.cargo/env" ]]; then
    . "$HOME/.cargo/env"
fi

# Added by LM Studio CLI (lms)
if [[ -f "/home/ulvican/.lmstudio/bin" ]]; then
    export PATH="$PATH:/home/ulvican/.lmstudio/bin"
fi

# EOF ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::
