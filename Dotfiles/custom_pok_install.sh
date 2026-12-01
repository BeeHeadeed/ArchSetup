#!/bin/sh

INSTALL_DIR="${HOME}/pok"
DIR_PATH="${HOME}/tmp/pokemon-colorscripts"
DOTFILES_DIR="${HOME}/pokemon-colorscripts/"

# A basic install script for pokemon-colorscripts

if [ -d "$DIR_PATH" ]; then
    echo "Directory $DIR_PATH already exists. Removing it."
    rm -rf "$DIR_PATH"
fi
if [ -d "$INSTALL_DIR" ]; then
    echo "Directory $INSTALL_DIR already exists. Removing it."
    rm -rf "$INSTALL_DIR"
    mkdir -p "$INSTALL_DIR"
fi
chmod 777 -R $INSTALL_DIR

git clone https://github.com/BeeHeadeed/more-pokemon-colorscript.git $DIR_PATH
chmod 777 -R $DIR_PATH

$DIR_PATH/install.sh $INSTALL_DIR $DOTFILES_DIR || return 1

export PATH="$DOTFILES_DIR:$PATH"