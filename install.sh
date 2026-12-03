#!/bin/bash

DOTFILE_DIR=$(dirname $(realpath ${BASH_SOURCE[0]}))
# insert some aliases
if ! grep -q "source $DOTFILE_DIR/bash_aliases" ~/.bash_aliases ; then
    echo "source $DOTFILE_DIR/bash_aliases" >> ~/.bash_aliases
fi

mkdir -p ~/.config/neomutt/
ln -sf "$DOTFILE_DIR/neomuttrc" ~/.config/neomutt/neomuttrc

if [ ! -f ~/.config/neomutt/credentials ]; then
    touch ~/.config/neomutt/credentials
    echo "Created empty ~/.config/neomutt/credentials"
fi

# ccache settings for kernel builds (PATH is handled in bash_aliases)
if command -v ccache >/dev/null; then
    # Share hits across worktrees/build dirs under $HOME
    ccache -o base_dir="$HOME"
    ccache -o hash_dir=false
    # Kbuild regenerates headers (autoconf.h, ...) during the build
    ccache -o sloppiness=include_file_ctime,include_file_mtime
    # Keep a size the user already chose; otherwise raise the 5G default
    if ccache -p | grep -q '^(default) max_size'; then
        ccache -o max_size=50G
    fi
    echo "Configured ccache ($(ccache -k max_size) max)"
else
    echo "ccache not installed; skipping (sudo apt install ccache, then re-run)"
fi

# Setup Vimrc wrapper
if [ ! -f ~/.vimrc ]; then
    echo "source $DOTFILE_DIR/vimrc" > ~/.vimrc
    echo "Created wrapper ~/.vimrc"
elif ! grep -q "source $DOTFILE_DIR/vimrc" ~/.vimrc ; then
    echo "source $DOTFILE_DIR/vimrc" >> ~/.vimrc
    echo "Added source line to ~/.vimrc"
fi

# Setup tmux wrapper
if [ ! -f ~/.tmux.conf ]; then
    echo "source $DOTFILE_DIR/tmux.conf" > ~/.tmux.conf
    echo "Created wrapper ~/.tmux.conf"
elif ! grep -q "source $DOTFILE_DIR/tmux.conf" ~/.tmux.conf ; then
    echo "source $DOTFILE_DIR/tmux.conf" >> ~/.tmux.conf
    echo "Added source line to ~/.tmux.conf"
fi

