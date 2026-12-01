# .bash_profile

# This file gets sourced when a new login bash shell session starts. GDM also
# sources this when user logs into graphical session.

# Get the aliases and functions ::::::::::::::::::::::::::::::::::::::::::::::::
#
# We source .bashrc so when user logs into an interactive session (ssh or getty)
# it has all the .bashrc goodness. ".bashrc" already checks for non-interactive
# sessions so we don't need to worry about it here.
#
# On Termux when a new session starts it first sources .bashrc then sources
# .bash_profile (weird...). If we don't check if it's sourced before we cause
# double sourcing of .bashrc here.
# If .bashrc sourced before, do not source again (prevent double sourcing)
if [ -z "$DOT_BASHRC_SOURCED" ]; then
    if [ -f ~/.bashrc ]; then
        . ~/.bashrc
    fi
fi
unset DOT_BASHRC_SOURCED

# User specific environment and startup programs
# ...

# Bash readline keybindings ::::::::::::::::::::::::::::::::::::::::::::::::::::

# If there are multiple matches for completion, Tab should cycle through them
bind 'TAB:menu-complete'
# And Shift-Tab should cycle backwards
bind '"\e[Z": menu-complete-backward'
# Display a list of the matching files. Don't blink and wait for a second tab
bind "set show-all-if-ambiguous on"
# Perform partial (common) completion on the first Tab press, only start
# cycling full results on the second Tab press (from bash version 5)
bind "set menu-complete-display-prefix on"

# Who added these to my precious profile ...

if [ -r "$HOME/.cargo/env" ]; then
    . "$HOME/.cargo/env"
fi

# Added by LM Studio CLI (lms)
if [ -f "$HOME/.lmstudio/bin" ]; then
    export PATH="$PATH:$HOME/.lmstudio/bin"
fi

