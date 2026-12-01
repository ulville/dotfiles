# filename: systemctl.bash
# Ulvican Kahya aka ulville 2026
# Last edited: 22.11.2026


# If systemctl doesn't exist return immediately
command -v systemctl &>/dev/null || return

# Basic systemctl commands
alias ctlsp="systemctl stop"
alias ctlst="systemctl start"
alias ctlrt="systemctl restart"
alias ctls="systemctl status"

# Enable/Disable commands for units
alias ctle='systemctl enable'
alias ctld='systemctl disable'

# Start and then view status of service
ctlsts ()
{
    systemctl start "$1"
    systemctl status "$1"
}

# Restart and then view status of service
ctlrts ()
{
    systemctl restart "$1"
    systemctl status "$1"
}

# Masking Units to disabling them
alias ctlmask='systemctl mask'
alias ctlunmask='systemctl unmask'

# List failed units and reset systemd system status
alias ctlfailed='systemctl --failed --all'
alias ctlrf='systemctl reset-failed'

# Reload modified unit files
alias ctldrd="systemctl daemon-reload"

