#!/bin/bash
# setup_update_script.sh
# Run this script with: bash setup_update_script.sh
# It will move the update script, set permissions, and configure sudoers safely.

SCRIPT_SRC="./system_update.sh"
SCRIPT_DEST="/usr/local/bin/system_update.sh"
SUDOERS_FILE="/etc/sudoers.d/dev_ops_system_update"
USERNAME=$(whoami)

echo "===== System Update Script Installer ====="

# Check root permission
if [ "$EUID" -ne 0 ]; then
  echo "Please run this installer as root (sudo bash setup_update_script.sh)"
  exit 1
fi

# Move script to /usr/local/bin
if [ -f "$SCRIPT_SRC" ]; then
  mv "$SCRIPT_SRC" "$SCRIPT_DEST"
  echo "[✔] Moved script to $SCRIPT_DEST"
else
  echo "[✖] Could not find $SCRIPT_SRC — make sure it's in the same folder."
  exit 1
fi

# Set permissions and ownership
chown root:root "$SCRIPT_DEST"
chmod 750 "$SCRIPT_DEST"
echo "[✔] Permissions set (root:root, 750)"

# Create sudoers file
echo "$USERNAME ALL=(root) NOPASSWD: $SCRIPT_DEST" > "$SUDOERS_FILE"
chmod 440 "$SUDOERS_FILE"
echo "[✔] Sudoers rule added at $SUDOERS_FILE"

# Verify syntax
visudo -cf "$SUDOERS_FILE" > /dev/null 2>&1
if [ $? -eq 0 ]; then
  echo "[✔] Sudoers syntax OK"
else
  echo "[✖] Warning: sudoers syntax error. File may not work properly!"
fi

echo
echo "===== Setup Complete ====="
echo "Now you can run the update anytime using:"
echo "sudo $SCRIPT_DEST"
echo "It will not ask for a password."
