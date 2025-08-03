#!/bin/sh

echo "Installing configuration files..."

# Create necessary directories
mkdir -p ~/.config
mkdir -p ~/.local/bin

# Install zsh configuration
if [ -f ".zshrc" ]; then
    echo "Installing .zshrc..."
    cp .zshrc ~/
    echo "✓ .zshrc installed"
else
    echo "⚠ .zshrc not found in config_files"
fi

# Install oh-my-posh configuration
if [ -f "perseusdg.omp.json" ]; then
    echo "Installing oh-my-posh theme..."
    cp perseusdg.omp.json ~/.config/
    echo "✓ oh-my-posh theme installed"
else
    echo "⚠ oh-my-posh theme not found in config_files"
fi

# Install oh-my-posh binary
if [ -f "oh-my-posh" ]; then
    echo "Installing oh-my-posh binary..."
    cp oh-my-posh ~/.local/bin/
    chmod +x ~/.local/bin/oh-my-posh
    echo "✓ oh-my-posh binary installed"
else
    echo "⚠ oh-my-posh binary not found in config_files"
fi

# Install neovim configuration
if [ -d "nvim" ]; then
    echo "Installing neovim configuration..."
    cp -r nvim ~/.config/
    echo "✓ neovim configuration installed"
else
    echo "⚠ neovim configuration not found in config_files"
fi

echo ""
echo "Installation complete!"
echo ""
echo "Next steps:"
echo "1. Restart your terminal or run 'source ~/.zshrc'"
echo "2. Make sure ~/.local/bin is in your PATH"
echo "3. Install oh-my-posh if not already installed: 'curl -s https://ohmyposh.dev/install.sh | bash -s'"
echo "4. For neovim, you may need to run ':PackerSync' or equivalent package manager command"