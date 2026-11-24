#!/bin/sh

INSTALL_DIR="${HOME}/pok"
DIR_PATH="${HOME}/tmp/pokemon-colorscripts"
DOTFILES_DIR="${HOME}/dotfiles/Dotfiles"

# A basic install script for pokemon-colorscripts

rm -rf $DIR_PATH
git clone https://github.com/BeeHeadeed/more-pokemon-colorscript.git $DIR_PATH
chmod 777 -R ${HOME}/tmp/

$DIR_PATH/install.sh $INSTALL_DIR $DOTFILES_DIR || return 1

export PATH="$INSTALL_DIR/pokemon-colorscripts:$PATH"