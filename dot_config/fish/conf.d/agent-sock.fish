# Ensure ~/.agent.sock always links to the active SSH_AUTH_SOCK
rm -f $HOME/.agent.sock
if set -q SSH_AUTH_SOCK
    ln -sf $SSH_AUTH_SOCK $HOME/.agent.sock
end
