# pacstrap -K /mnt base base-devel linux linux-headers linux-firmware sudo git nano vim fastfetch htop make cmake curl wget bluez bluez-utils networkmanager cargo gcc mpv pipewire efibootmgr grub dosfstools mtools
# genfstab -U /mnt >> /mnt/etc/fstab

#arch-chroot /mnt
# user creation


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