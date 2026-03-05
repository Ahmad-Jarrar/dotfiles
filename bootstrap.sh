#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "$0")" && pwd)"
BACKUP_DIR="$HOME/dotfiles_backup/$(date +%Y%m%d_%H%M%S)"
ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"

# --- Install Oh My Zsh ---
if [[ ! -d "$HOME/.oh-my-zsh" ]]; then
    echo "Installing Oh My Zsh..."
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
else
    echo "Oh My Zsh already installed"
fi

# --- Install Powerlevel10k theme ---
P10K_DIR="${ZSH_CUSTOM}/themes/powerlevel10k"
if [[ ! -d "$P10K_DIR" ]]; then
    echo "Installing Powerlevel10k..."
    git clone --depth=1 https://github.com/romkatv/powerlevel10k.git "$P10K_DIR"
else
    echo "Powerlevel10k already installed"
fi

# --- Install custom plugins ---
PLUGINS_DIR="${ZSH_CUSTOM}/plugins"

if [[ ! -d "$PLUGINS_DIR/zsh-autosuggestions" ]]; then
    echo "Installing zsh-autosuggestions..."
    git clone https://github.com/zsh-users/zsh-autosuggestions "$PLUGINS_DIR/zsh-autosuggestions"
else
    echo "zsh-autosuggestions already installed"
fi

if [[ ! -d "$PLUGINS_DIR/zsh-syntax-highlighting" ]]; then
    echo "Installing zsh-syntax-highlighting..."
    git clone https://github.com/zsh-users/zsh-syntax-highlighting "$PLUGINS_DIR/zsh-syntax-highlighting"
else
    echo "zsh-syntax-highlighting already installed"
fi

# --- Create vim undo directory ---
mkdir -p "$HOME/.vim/undodir"

# --- Symlink dotfiles ---
files=(
    .zshrc
    .vimrc
    .gitconfig
    .gitignore_global
    .p10k.zsh
)

backup_needed=false
for file in "${files[@]}"; do
    target="$HOME/$file"
    if [[ -e "$target" && ! -L "$target" ]]; then
        backup_needed=true
        break
    fi
done

if $backup_needed; then
    echo "Backing up existing dotfiles to $BACKUP_DIR"
    mkdir -p "$BACKUP_DIR"
    for file in "${files[@]}"; do
        target="$HOME/$file"
        if [[ -e "$target" && ! -L "$target" ]]; then
            cp "$target" "$BACKUP_DIR/$file"
            echo "  Backed up $file"
        fi
    done
fi

for file in "${files[@]}"; do
    source="$DOTFILES_DIR/$file"
    target="$HOME/$file"

    if [[ ! -f "$source" ]]; then
        echo "  Skipping $file (not in dotfiles repo)"
        continue
    fi

    if [[ -L "$target" ]]; then
        rm "$target"
    elif [[ -e "$target" ]]; then
        rm "$target"
    fi

    ln -s "$source" "$target"
    echo "  Linked $file"
done

echo "Done! Restart your shell or run: source ~/.zshrc"
