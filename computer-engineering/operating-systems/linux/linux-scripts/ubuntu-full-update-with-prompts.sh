#!/bin/bash

# ==========================================
#       UBUNTU SYSTEM MAINTENANCE
# ==========================================

set -o pipefail

echo ""
echo "======================================="
echo "       UBUNTU SYSTEM MAINTENANCE"
echo "======================================="

# 1. Update APT Packages
echo ""
echo "--- Updating APT Packages ---"

if sudo apt update && sudo apt full-upgrade -y; then
    sudo apt autoremove -y
    sudo apt autoclean
    echo "APT updates completed."
else
    echo "WARNING: APT update failed."
fi


# 2. Update Flatpak Applications
echo ""
echo "--- Updating Flatpak Applications ---"

if command -v flatpak &>/dev/null; then
    if flatpak update -y; then
        flatpak uninstall --unused -y
        echo "Flatpak updates completed."
    else
        echo "WARNING: Flatpak update failed."
    fi
else
    echo "Flatpak is not installed. Skipping."
fi


# 3. Update Snap Packages
echo ""
echo "--- Updating Snap Packages ---"

if command -v snap &>/dev/null; then
    if sudo snap refresh; then
        echo "Snap updates completed."
    else
        echo "WARNING: Snap update failed."
    fi
else
    echo "Snap is not installed. Skipping."
fi


# 4. Update Node.js using NVM
echo ""
echo "--- Updating Node.js (NVM) ---"

export NVM_DIR="${NVM_DIR:-$HOME/.nvm}"

if [ -s "$NVM_DIR/nvm.sh" ]; then

    source "$NVM_DIR/nvm.sh"

    # Install latest LTS and migrate global npm packages
    if nvm install --reinstall-packages-from=current 'lts/*'; then

        # Set latest LTS as default
        nvm alias default 'lts/*'

        echo "Node.js update completed."
        echo "Node.js: $(node --version)"
        echo "npm: $(npm --version)"

    else
        echo "WARNING: Node.js update failed."
    fi

else
    echo "NVM not found. Skipping Node.js update."
fi


# 5. Update pnpm
echo ""
echo "--- Updating pnpm ---"

if command -v pnpm &>/dev/null; then

    # Avoid updating from inside a project directory
    cd "$HOME" || exit 1

    if pnpm self-update; then
        echo "pnpm update completed."
    else
        echo "WARNING: pnpm update failed."
    fi

    echo "pnpm: $(pnpm --version)"

else
    echo "pnpm is not installed. Skipping."
fi


# 6. Final Version Summary
echo ""
echo "======================================="
echo "          UPDATE SUMMARY"
echo "======================================="

echo "Ubuntu:"
lsb_release -ds 2>/dev/null || echo "Unknown"

echo ""
echo "Node.js:"
node --version 2>/dev/null || echo "Not installed"

echo ""
echo "npm:"
npm --version 2>/dev/null || echo "Not installed"

echo ""
echo "pnpm:"
pnpm --version 2>/dev/null || echo "Not installed"

echo ""
echo "======================================="
echo "       MAINTENANCE COMPLETE!"
echo "======================================="
echo ""
