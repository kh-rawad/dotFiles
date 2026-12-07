#!/bin/bash
## install tmux from source
echo "--- Installing tmux from source"

# ── Version ───────────────────────────────────────────────────────────────────
# Pin to a specific tmux release so the source build and the download URL
# stay in sync.  The script skips the build when this version is already
# installed at ~/.local/bin/tmux.
VERSION="3.6a"

if [[ $OSTYPE == 'linux'* ]]; then
    if "$HOME/.local/bin/tmux" -V 2>/dev/null | grep -q "tmux ${VERSION}"; then
        echo "--- Tmux ${VERSION} is already installed"
    elif grep -Eqi 'debian|ubuntu|mint' /etc/*release 2>/dev/null; then
        if ! command -v make >/dev/null 2>&1; then
            echo "--- Building tmux requires a C compiler and make (Debian/Ubuntu: build-essential)."
            return 1
        fi

        if ! (
            tmpdir=$(mktemp -d) &&
            trap 'rm -rf -- "$tmpdir"' EXIT &&
            cd "$tmpdir" &&
            wget "https://github.com/tmux/tmux/releases/download/${VERSION}/tmux-${VERSION}.tar.gz" &&
            tar -zxf "tmux-${VERSION}.tar.gz" &&
            cd "tmux-${VERSION}" &&
            ./configure --prefix="$HOME/.local" &&
            make && make install
        ); then
            echo "--- Tmux build or installation failed. Check build dependencies, including a C compiler, make, libevent, and ncurses."
            return 1
        fi
        echo "--- Tmux ${VERSION} installed successfully"
    else
        echo "--- Unsupported Linux distribution. Please install tmux manually."
    fi
fi


