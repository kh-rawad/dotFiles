#!/bin/bash
## installs nvm (Node Version Manager)
echo "--- Installing NVM (Node Version Manager)"

# ── Version ───────────────────────────────────────────────────────────────────
# nvm install script release.  Update to pin to a newer nvm version.
VERSION="0.40.0"

: "${LOCALDIST_EXPORTS:=./exports}"

if ! is_termux; then
    installer="$(mktemp)" || return 1
    if ! curl -fsSL "https://raw.githubusercontent.com/nvm-sh/nvm/v${VERSION}/install.sh" -o "$installer"; then
        rm -f "$installer"
        echo "--- Failed to download NVM installer"
        return 1
    fi
    profile="$(mktemp)" || { rm -f "$installer"; return 1; }
    if ! PROFILE="$profile" bash "$installer"; then
        rm -f "$installer" "$profile"
        echo "--- Failed to install NVM"
        return 1
    fi
    rm -f "$installer" "$profile"
    
    # export for installer use
    export NVM_DIR="$HOME/.nvm"
    if [[ ! -s "$NVM_DIR/nvm.sh" ]]; then
        echo "--- NVM initialization script not found"
        return 1
    fi
    \. "$NVM_DIR/nvm.sh" || return 1
    [ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

    nvm install 22 || { echo "--- Failed to install Node.js 22"; return 1; }
    nvm use 22 --silent || { echo "--- Failed to activate Node.js 22"; return 1; }

    NVM_BLOCK='#[DOTFILES_NVM]
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion
nvm use 22 --silent 2>/dev/null
#[/DOTFILES_NVM]
'
    append_block_once "$LOCALDIST_EXPORTS" "#[DOTFILES_NVM]" "$NVM_BLOCK"
fi

command -v node >/dev/null 2>&1 && echo "--- NodeJS Version:" "$(node -v)"
command -v npm >/dev/null 2>&1 && echo "--- NPM Version:" "$(npm -v)"

