# filename: clipget.bash
# Ulvican Kahya aka ulville 202x
# Last Edited: 22.11.2026

# Print clipboard content to stdout
clipget() {
    if [[ -n "$SSH_CONNECTION" ]]; then
        local base64 respond
        echo "Sending OSC52 query sequence" >&2
        printf '\e]52;c;?\a' >&2
        # TODO: This assumes we get an OSC52 seq back. If terminal doesn't
            # support OSC52 query/paste, we won't. So this will hang forever.
            # We probably should put a timeout and check it with it's exit code.
        # TODO: Also we can very well get a `\` character from user. We could
            # add a minimum character limit, but it still doesn't guarantee a
            # osc52 response. We should also check it afterwards. If it's not a
            # osc52 code we should NOT decode with base64, rather use the string
            # as it is.
        read -rs -d '\' respond
        base64=${respond#*]52;c;}
        base64=${base64::-1}
        base64 -d <<< "$base64"
        # xxd <<< "$base64"
        return
    fi
    termux-clipboard-get 2>/dev/null ||
        xclip -selection c -o
}

# Copy stdin to clipboard
clipset() {
    if [[ -n "$SSH_CONNECTION" ]]; then
        echo "Sending OSC52 sequence" >&2
        printf '\e]52;c;%s\a' "$(base64 | tr -d '\n')"
        return
    fi
    termux-clipboard-set 2>/dev/null ||
        xclip -selection c -i
}

# alias clipget="xclip -selection c -o"
# alias clipset="xclip -selection c -i"
