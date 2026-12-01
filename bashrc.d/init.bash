# This is ~/.bashrc.d/init.bash
# We source subdirectories here

source_dir_content() {
    local directory=$1
    local rc

    if [ -d "$directory" ]; then
        for rc in "$directory"/*; do
            if [ -f "$rc" ]; then
                . "$rc"
            fi
        done
    fi
}

# SOURCE CUSTOM FUNCTIONS DIRECTORY
source_dir_content ~/.bashrc.d/functions

# SOURCE BASH COMPLETIONS DIRECTORY
source_dir_content ~/.bashrc.d/completions

# SOURCE OVERWRITES DIRECTORY
# This directory does not synced by git. Put your overwrites and secrets here.
source_dir_content ~/.bashrc.d/overwrites

