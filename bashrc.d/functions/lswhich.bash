# filename: lswhich.bash
# Ulvican Kahya aka ulville 202x
# Last Edited: 22.11.2026

# Resolve a command's location up to the symbolic link destination and show its
# file type

lswhich ()
{
    # Before its current form this was a simple replacement for
    # `which $1 | ls -l` hence the name...

    # TODO: `which` on my system is an alias and does more then regular `which`.
    #       So probably I should not depend on it to detect funcs and aliases

    local _which="$(which $1)"
    echo "$_which"
    local first_word="$(head -1 <<< ${_which} | cut -d ' ' -f 1)"
    local second_line="$(sed '2q;d' <<< ${_myvar})"
    if [[ "$first_word" == "alias" ]]; then
        local _command="$(tail -1 <<< ${_which} | xargs)"
    elif [[ "$(sed '2q;d' <<< ${_which} | xargs)" == "{" ]]; then
        return
    else
        local _command="$_which"
    fi
    local link_target="$(readlink -f ${_command})"
    if [[ "$link_target" != "$_command" ]]; then
        namei "$_command" | awk '$1=="l"'
    fi
    file "$link_target"
}
