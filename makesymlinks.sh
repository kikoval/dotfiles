#!/bin/bash
# Symlink the dotfiles in this repo into $HOME.
# An existing file that is not the correct link is moved to ~/dotfiles_old.
# Safe to run again.
set -eu

dir=$(cd "$(dirname "$0")" && pwd)
olddir=~/dotfiles_old
files="bashrc blerc vimrc vim gitconfig ackrc tigrc"

for file in $files; do
    target=~/.$file
    if [ "$(readlink "$target")" = "$dir/$file" ]; then
        echo "$target: already linked"
        continue
    fi
    if [ -e "$target" ] || [ -L "$target" ]; then
        mkdir -p "$olddir"
        echo "$target: moved to $olddir"
        mv "$target" "$olddir/"
    fi
    ln -sn "$dir/$file" "$target"
    echo "$target: linked"
done
