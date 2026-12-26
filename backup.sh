#!/bin/bash
set -e
cd "$(dirname "$0")"

# configuracoes do Cinnamon
dconf dump /org/cinnamon/ > cinnamon.dconf

#listas de pacotes
pacman -Qqen > pacotes.txt
pacman -Qqem > pacotes-aur.txt || true

cp ~/.bashrc bashrc
cp ~/.config/starship.toml starship.toml