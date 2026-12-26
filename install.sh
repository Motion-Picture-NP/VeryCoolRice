
#!/usr/bin/env bash
set -euo pipefail

## GIT CLONE
RICE_DIR="$HOME/verycoolrice"

if [[ ! -d "$RICE_DIR/.git" ]]; then
    git clone https://github.com/Motion-Picture-NP/VeryCoolRice.git "$RICE_DIR"
else
    git -C "$RICE_DIR" pull --ff-only
fi

cd "$RICE_DIR"


CONFIG_DIR="$HOME/.config"
BACKUP_DIR="$HOME/.config/verycoolrice-backup/$(date +%Y%m%d-%H%M%S)"

FOLIO_URL="https://github.com/folio-browser/desktop/releases/download/v0.5.4b/Folio-linux-x86_64.tar.xz"
TEMP_DIR="$(mktemp -d)"

cleanup() {
    rm -rf "$TEMP_DIR"
}
trap cleanup EXIT

echo "Installing Folders and packages..."

backup() {
    local target="$1"

    if [[ -e "$target" || -L "$target" ]]; then
        mkdir -p "$BACKUP_DIR$(dirname "$target")"
        echo "Backing up: $target"
        mv "$target" "$BACKUP_DIR$target"
    fi
}

sudo pacman -S --needed git curl tar hyprland kitty noctalia

# Check rice files
for item in hypr kitty Wallpapers noctalia-full-config.toml; do
    [[ -e "$RICE_DIR/$item" ]] || {
        echo "ERROR: Missing $item"
        exit 1
    }
done

## HYPRLAND
backup "$CONFIG_DIR/hypr"
mkdir -p "$CONFIG_DIR"
cp -a "$RICE_DIR/hypr" "$CONFIG_DIR/hypr"

## KITTY
backup "$CONFIG_DIR/kitty"
cp -a "$RICE_DIR/kitty" "$CONFIG_DIR/kitty"

## NOCTALIA SHELL
mkdir -p "$CONFIG_DIR/noctalia"
backup "$CONFIG_DIR/noctalia/config.toml"
cp "$RICE_DIR/noctalia-full-config.toml" \
    "$CONFIG_DIR/noctalia/config.toml"

## WALLPAPERS
mkdir -p "$HOME/Pictures"
backup "$HOME/Pictures/Wallpapers"
cp -a "$RICE_DIR/Wallpapers" "$HOME/Pictures/Wallpapers"

## FOLIO BROWSER
echo "Downloading Folio..."

curl -fL "$FOLIO_URL" -o "$TEMP_DIR/Folio.tar.xz"

echo "Extracting Folio..."
mkdir -p "$TEMP_DIR/extracted"
tar -xJf "$TEMP_DIR/Folio.tar.xz" -C "$TEMP_DIR/extracted"

# Verify executable exists
FOLIO_BINARY="$TEMP_DIR/extracted/folio/folio"

if [[ ! -f "$FOLIO_BINARY" ]]; then
    echo "ERROR: Folio executable not found at expected path."
    exit 1
fi

echo "Installing Folio into /opt..."

sudo mkdir -p /opt/folio

if [[ -e /opt/folio/folio ]]; then
    sudo mv /opt/folio/folio "/opt/folio/folio-backup-$(date +%Y%m%d-%H%M%S)"
fi

sudo cp -a "$TEMP_DIR/extracted/folio" /opt/folio/folio
sudo chmod +x /opt/folio/folio/folio

## SET BROWSER LAUNCHER
sudo ln -sfn /opt/folio/folio/folio /usr/local/bin/folio

echo
echo "VeryCoolRice and Folio installed"
if [[ -x /opt/folio/folio/folio ]]; then
    echo "Folio executable verified!"
else
    echo "Folio installation failed!"
    exit 1
fi
echo "Config backups: $BACKUP_DIR"
