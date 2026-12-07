#!/bin/bash
## install copilot-cli

# ── Version ───────────────────────────────────────────────────────────────────
# No pinned version.  `npm install -g @github/copilot` always fetches the
# latest published npm package; the Vim plugin clones master from GitHub.

echo "--- Installing GitHub Copilot CLI"
if [[ $OSTYPE == 'darwin'* ]]; then
    brew install --cask github-copilot || return 1
else
    npm install -g @github/copilot || return 1
fi

## install copilot vim plugin
echo "--- Installing GitHub Copilot Vim Plugin"
if [[ $OSTYPE == 'darwin'* ]]; then
    if [[ ! -d "$HOME/.config/nvim/pack/github/start/copilot.vim" ]]; then
        git clone --depth=1 https://github.com/github/copilot.vim.git \
            "$HOME/.config/nvim/pack/github/start/copilot.vim" || return 1
    fi
else
    if [[ ! -d "$HOME/.vim/pack/github/start/copilot.vim" ]]; then
        git clone --depth=1 https://github.com/github/copilot.vim.git \
            "$HOME/.vim/pack/github/start/copilot.vim" || return 1
    fi
    echo "^^ Open Vim and run :Copilot setup to complete installation"
fi


### additional steps for termux on android (copilot-cli)
if is_termux; then
   echo "--- Additional steps for Termux on Android"
   pkg install -y build-essential python
   npm install -y -g node-gyp node-pty
   npm install -y -g @github/copilot

   mkdir -p /data/data/com.termux/files/usr/lib/node_modules/@github/copilot/prebuilds/android-arm64 
   cp /data/data/com.termux/files/usr/lib/node_modules/node-pty/build/Release/pty.node /data/data/com.termux/files/usr/lib/node_modules/@github/copilot/prebuilds/android-arm64/pty.node
fi


echo "to use copilot RUN: copilot auth login"
