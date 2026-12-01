# filename: aliases.bash
# Ulvican Kahya aka ulville 202x
# Last Edited: 22.11.2026

# NOTE: We can modularize some of these in ~/.bashrc.d/functions/

# Archive without compressing
tarw ()
{
    tar -cvf "$1.tar.gz" "$2"
}

# Archive with compressing (gzip)
targz ()
{
    tar -zcvf "$1.tar.gz" "$2"
}

# Unarchive in folder with archive name
untar ()
{
    tar -xvf "$1"
}

# Unarchive to specified path
untarto ()
{
    local source_tarfile="$1"
    local destination="$2"

    if [[ -f "$source_tarfile" ]]; then
        mkdir -p "$destination"
    fi
    tar -xvf "$source_tarfile" -C "$destination"
}

# List all files including hidden ones. Show sizes in human-readable format
alias lah="ls -lah --color=auto"
alias la="ls -a --color=auto"
alias ll='ls -l --color=auto'
alias lla="ls -la --color=auto"
alias l.='ls -d .* --color=auto'

# FZF utilities ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::

# Fuzzy Finder for all manpages with a preview pane
__ulv_universal_get_manpage_names_and_sections() {
    local names sects
    local -a names_arr sects_arr
    while read -r line; do
        names="${line%%(*}"
        # names="${names%"${names##*[![:space:]]}"}"
        names="${names// /}"
        sects="${line%%)*}"
        sects="${sects#*\(}"
        sects="${sects// /}"
        IFS=',' read -r -a names_arr <<< "$names"
        IFS=',' read -r -a sects_arr <<< "$sects"
        local name
        for name in "${names_arr[@]}"; do
            echo "$name ${sects_arr[0]}"
        done
    done < <(man -k .)
}
fman() {
    local prev=$'echo {} | awk \'{printf "%s ", $2} {print $1}\' | xargs -r man'

    # man -k . | tr -d '()' | awk '{printf "%s ", $1} {print $2}' |
    __ulv_universal_get_manpage_names_and_sections |
        fzf -q "$1" --prompt='man> ' --preview "$prev" |
        awk '{printf "%s ", $2} {print $1}' |
        xargs -r man
        # tr -d '()' |
}

# Search file using fzf and open it in EDITOR
fzvim() {
    local walker_root="."
    if [[ -n "$1" ]]; then
        walker_root="$1"
    fi
    fzf \
        --preview 'bat --color=always --style=numbers --line-range :500 {}' \
        --bind "enter:become($EDITOR {})" \
        --walker-root="$walker_root"
}

# Get n'th line of file
getline ()
{
    head -n"$1" | tail -n1
}

# Get last command
getlast() {
    # TODO: also get last n commands starting with string
    if [[ "$1" =~ ^[0-9]+$ ]]; then
        while read -r line; do
            echo $line
        done < <(fc -ln -- -"$1" -1)
        return
    fi
    # fc -ln "$1" "$1" | sed '1s/^[[:space:]]*//'
    read -r line < <(fc -ln "$1" "$1")
    echo $line
}

# Get Ethernet IP address
alias ipet="ip a s enp108s0 | grep -E -o 'inet [0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}' | cut -d' ' -f2"

# Get Wi-fi IP address
alias ipwl="ip a s wlo1 | grep -E -o 'inet [0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}' | cut -d' ' -f2"

# vimwiki
alias wiki="nvim -c ':cd ~/Notes | VimwikiIndex'"
alias nvimconf="nvim -c ':cd ~/.config/nvim'"
alias nvconf="nvim -c ':cd ~/.config/nvim'"

# HAL Project Screensaver
alias hal='mpv --panscan=1.0 --fs --loop-file=inf $HOME/Videolar/HAL\ 9000\ Screensaver\ 4K\ \(16\:9\ Widescreen\)\ \[C1U_OXCZ2NE\].mp4'

# CMATRIX in linux VT
cmatrix-vt() {
    (sleep .01; setfont -d matrix) &
    LC_ALL=C cmatrix -fl "$@"
    sleep .03
    setfont ter-922n
}

# find suppress errors
find-ne() {
    find "$@" 2>/dev/null
}

# always run nvim in en_US locale
command -v nvim &>/dev/null &&
    alias nvim="LC_ALL=en_US.UTF8 nvim"

alias cd..="cd .."
alias cd-="cd -"
