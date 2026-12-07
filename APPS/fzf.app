#!/bin/bash
## install fzf
echo "--- Installing fzf"
# ── Version ───────────────────────────────────────────────────────────────────
# No pinned version.  fzf is cloned from upstream master; install.sh inside
# the clone always pulls the latest release binary.  To pin, replace the
# git URL with a specific tag, e.g.:
#   https://github.com/junegunn/fzf.git v0.60.3

: "${LOCALDIST_EXPORTS:=./exports}"

if [[ $OSTYPE == 'darwin'* ]]; then
    brew install fzf
elif is_termux; then
    pkg install -y fzf
else
    # [[ ! -d $HOME/.fzf ]] && git clone --depth 1 https://github.com/junegunn/fzf.git $HOME/.fzf
    # $HOME/.fzf/install --key-bindings --no-completion --no-update-rc
    if [[ -d "$HOME/.fzf" ]]; then
        "$HOME/.fzf/install" --key-bindings --completion --no-update-rc --xdg || return 1
    else
        ( run_install_script \
            https://github.com/junegunn/fzf.git \
            "$HOME/.fzf" \
            ./install --key-bindings --completion --no-update-rc --xdg ) || return 1
    fi
fi

FZF_BLOCK='#[DOTFILES_FZF]
# fzf exports
if [[ ! "$PATH" == *$HOME/.fzf/bin* ]]; then
    PATH="$HOME/.fzf/bin:${PATH}"
fi
[ -n "$BASH_VERSION" ] && source "${XDG_CONFIG_HOME:-$HOME/.config}"/fzf/fzf.bash 2>/dev/null
[ -n "$ZSH_VERSION" ] && source "${XDG_CONFIG_HOME:-$HOME/.config}"/fzf/fzf.zsh 2>/dev/null
export FZF_DEFAULT_OPTS="--height 40% --layout reverse --border"
#[/DOTFILES_FZF]
'

# Replace old generated FZF block (if present) then append the corrected block once.
sed -i '/^#\[DOTFILES_FZF\]$/,/^#\[\/DOTFILES_FZF\]$/d' "$LOCALDIST_EXPORTS" 2>/dev/null
append_block_once "$LOCALDIST_EXPORTS" "#[DOTFILES_FZF]" "$FZF_BLOCK"
