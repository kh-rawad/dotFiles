#!/bin/bash
echo "--- Installing VIM"

if [[ ! -f "$HOME/.vim/autoload/plug.vim" ]]; then
    ( manual_install \
        https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim \
        plug.vim \
        "$HOME/.vim/autoload" ) || { echo "Failed to install vim-plug"; return 1; }
fi
echo "--- Installing VIM Config"
cp -f ./vimrc "$HOME/.vimrc" || { echo "Failed to install Vim config"; return 1; }
echo "--- Installing Vim plugins"
vim -N -u "$HOME/.vimrc" --cmd 'set eventignore+=BufEnter' -es -V1 \
    +'PlugInstall --sync' +qall </dev/null || {
    echo "Failed to install Vim plugins"
    return 1
}
sed -i 's/"colorscheme gruvbox/colorscheme gruvbox/' "$HOME/.vimrc" || {
    echo "Failed to enable Vim colorscheme"
    return 1
}
echo "--- VIM Config installed successfully"
