#!/bin/bash
# ── Version ───────────────────────────────────────────────────────────────────
# No pinned version.  oh-my-zsh always installs master; zsh-autosuggestions
# clones its default branch.  To pin, replace the URLs below with tagged
# release tarballs.

echo "--- Installing oh-my-zsh"
if [[ -d "$HOME/.oh-my-zsh" ]]; then
    echo "--- Oh My Zsh already installed"
else
    installer="$(mktemp)" || return 1
    if ! curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh -o "$installer"; then
        rm -f "$installer"
        echo "--- Failed to download Oh My Zsh installer"
        return 1
    fi
    if ! sh "$installer" "" --unattended; then
        rm -f "$installer"
        echo "--- Failed to install Oh My Zsh"
        return 1
    fi
    rm -f "$installer"
fi

echo "--- Installing zsh-autosuggestions"
if [[ ! -d "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-autosuggestions" ]]; then
    git clone https://github.com/zsh-users/zsh-autosuggestions "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-autosuggestions" || {
        echo "--- Failed to install zsh-autosuggestions"
        return 1
    }
fi

echo "--- zsh addons installed successfully"
