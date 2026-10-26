# All my Dotfiles

[Chezmoi](https://www.chezmoi.io/)-based dotfiles repository.

## Setup

Packages dependencies are installed with [Brew](https://brew.sh/). Use setup script to install everything:

```sh
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/LucaZulberti/dotfiles/HEAD/setup.sh)"
```

## Password managers and SSH

The `zulberti` OS user (work) uses no password manager: secrets and public keys are requested by `chezmoi init` prompts and stored in the local chezmoi configuration. Personal profiles use Bitwarden: `rbw` reads template credentials, while the Bitwarden desktop app provides the SSH agent. These are separate sessions; rbw itself is not the SSH agent.

On each personal machine, configure rbw locally, outside this repository:

```sh
rbw config set base_url <your-server-url>
rbw config set email <your-account-email>
rbw login
rbw unlock
```

Provisioning installs rbw and pinentry for personal profiles. Never commit rbw's configuration, account email, passwords or session tokens. If login or synchronization is needed, do it explicitly, not at shell startup. UUIDs in `bitwarden.items` select imported credential entries. Missing entries or empty fields stop rendering rather than overwriting a working credential.

Only public SSH keys are versioned. The GitHub public key also selects the personal Git signing identity; the prior public key stays trusted for historical signatures. GitHub's online signing-key registration is managed separately.

Enable the Bitwarden desktop SSH agent on personal machines. macOS uses the App Store socket (with the .dmg socket as a shell fallback); Linux uses `~/.bitwarden-ssh-agent.sock`. Valid forwarded/custom agents are preserved. WSL uses the native Windows SSH tools and requires the Windows Bitwarden SSH agent to be enabled separately.

The macOS LaunchAgent sets `SSH_AUTH_SOCK` at login for newly launched GUI applications. Load it after applying and restart already-running apps that inherited an old socket. Existing terminal/multiplexer sessions may need `source ~/.config/fish/conf.d/ssh-agent.fish` and `reload-ssh-agent`.

Review and apply only migration targets. Avoid printing diffs of credential files; compare rendered bytes privately instead. The renamed shell file is removed via `.chezmoiremove`; a one-time cleanup script removes the two exact retired personal targets that are ignored to preserve their work sources. Work files and unrelated vault/application data are preserved. No automatic commit or push is part of migration.

### Restoring forwarded agents after tmux reattachment

`reload-ssh-agent` remains available in Fish and Bash on servers, independently of the password manager and OS username. It probes the current socket first, then forwarded sockets in `/tmp/ssh-*/agent.*` and `~/.ssh/agent/*`, and only then local desktop-agent sockets. The client may use any desktop agent; the server does not need to access any vault. A reachable populated forwarded agent takes precedence over a local desktop agent. SSH agent forwarding remains enabled for all profiles.
