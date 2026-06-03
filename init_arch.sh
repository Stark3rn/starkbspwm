#!/bin/bash

echo "Updating System..."
sudo pacman -Syu

echo "Installing packages..."
sudo pacman -S bspwm polybar picom sxhkd copyq kitty neovim rofi rofimoji pamixer brightnessctl flameshot feh git lightdm lightdm-gtk-greeter firefox thunar

echo "Enabling lightdm greeter"
sudo systemctl enable lightdm.service

echo "Installing yay..."
git clone https://aur.archlinux.org/yay.git /tmp
makepkg -si /tmp/yay

echo "Installing some yay packages..."
yay -S neofetch codium

echo "Copying dotfiles..."
sudo chmod +x dotfiles/*/*
cp dotfiles/* ~/.config

echo "Applying bashrc scripts"
./scripts/set_prompt.sh
./scripts/show_neofetch.sh

echo "Copying and applying wallpaper..."
cp -R Pictures ~/Pictures
feh --bg-scale ~/Pictures/wallpaper_1.jpg

echo "Installing fonts..."
yay -S ttf-jetbrains-mono-nerd
sudo pacman -S --needed noto-fonts noto-fonts-emoji

echo "Done. Try rebooting your system now !"
