# _lswhich_completion() {
#     local cur
#     COMPREPLY=()
#     cur="${COMP_WORDS[COMP_CWORD]}"
#
#     # Complete with all available commands
#     if [[ $COMP_CWORD -eq 1 ]]; then
#         COMPREPLY=( $(compgen -c -- "$cur") )
#     fi
# }

# complete -F _lswhich_completion lswhich
complete -c lswhich

