# Remove only the retired work-token forwarding entry inherited by WSL.
set -e OP_SERVICE_ACCOUNT_TOKEN
if set -q WSLENV
    set -l entries
    for entry in (string split : -- "$WSLENV")
        if not string match -qr '^OP_SERVICE_ACCOUNT_TOKEN(/.*)?$' -- "$entry"
            set -a entries "$entry"
        end
    end
    set -gx WSLENV (string join : -- $entries)
end
alias ssh='ssh.exe'
alias ssh-add='ssh-add.exe'
alias scp='scp -S ssh.exe'
alias sftp='sftp.exe'
set -x GIT_SSH 'ssh.exe'
set -x GIT_SSH_COMMAND 'ssh.exe'
