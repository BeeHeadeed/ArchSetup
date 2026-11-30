# pacstrap -K /mnt base linux linux-firmware

auto_sudo() {
  # Usage: auto_sudo <command> [args...]
  if [[ $EUID -eq 0 ]]; then
    "$@"
  else
    sudo "$@"
  fi
}

# sudo pacman -S 

auto_sudo pacman -S --needed git base-devel 
git clone --depth 1 https://github.com/HyDE-Project/HyDE ~/HyDE
cd ~/HyDE/Scripts
./install.sh