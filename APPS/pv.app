#!/bin/bash
## install pv (Pipe Viewer)
echo "--- Installing PV (Pipe Viewer)"

install_from_source \
    "https://ivarch.com/s/pv-1.11.0.tar.gz" \
    "pv" \
    "$HOME/.local/bin" || {
    echo "PV installation failed. Building PV requires a C compiler and make (Debian/Ubuntu: build-essential)."
    return 1
}
echo "--- PV installed successfully"