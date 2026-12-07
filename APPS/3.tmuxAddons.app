#!/bin/bash
## install tmux plugins manager
echo "--- Installing Tmux Config"

# ── Version ───────────────────────────────────────────────────────────────────
# No pinned version.  Tmux Plugin Manager (TPM) clones latest from GitHub;
# plugins are installed at their master/main heads.
cp -f tmux.conf "$HOME/.tmux.conf" || { echo "--- Failed to install tmux config"; return 1; }
if ! PATH="$HOME/.local/bin:$PATH" command -v tmux >/dev/null 2>&1; then
    echo "--- Tmux is not installed; cannot install tmux plugins."
    return 1
fi
if [[ ! -d "$HOME/.tmux/plugins/tpm" ]]; then
    git clone https://github.com/tmux-plugins/tpm "$HOME/.tmux/plugins/tpm" || {
        echo "--- Failed to install Tmux Plugin Manager"
        return 1
    }
fi
PATH="$HOME/.local/bin:$PATH" "$HOME/.tmux/plugins/tpm/bin/install_plugins" || {
    echo "--- Failed to install tmux plugins"
    return 1
}
echo "--- Tmux Config installed successfully"
