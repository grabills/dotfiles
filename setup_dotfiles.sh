# 1. Setup the directory
mkdir -p ~/dotfiles
cd ~/dotfiles

# 2. List the folders inside ~/.config/ that you want to move
#    Add or remove names as needed (e.g., alacritty, fish, mako)
APPS=(hypr waybar wofi kitty nvim swaync firefox)

# 3. The Loop
for app in "${APPS[@]}"; do
    if [ -d "$HOME/.config/$app" ]; then
        echo "Grabbing $app..."
        
        # Create the Stow directory structure (e.g. ~/dotfiles/hypr/.config/)
        mkdir -p "$app/.config"
        
        # Move the actual config folder into the dotfiles repo
        mv "$HOME/.config/$app" "$app/.config/"
        
        # Link it back immediately using Stow
        stow "$app"
    else
        echo "Skipping $app (not found in ~/.config)"
    fi
done
