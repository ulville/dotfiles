# filename: tty-clock_podman.bash
# Ulvican Kahya aka ulville 202x
# Last Edited: 22.11.2026

# tty-clock to podman image

# If tty-clock already exists return
command -v tty-clock &>/dev/null && return

# If podman doesn't exist return
command -v podman &>/dev/null || return

alias tty-clock="podman run --tz=local -it docker.io/defnotgustavom/tty-clock /tty-clock"
