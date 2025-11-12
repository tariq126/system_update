#!/bin/bash
# /usr/local/bin/system_update.sh

echo "===== Starting System Update ====="
sudo /usr/bin/apt update -y && sudo /usr/bin/apt upgrade -y
sudo /usr/bin/apt-get autoremove -y && sudo /usr/bin/apt-get autoclean -y
echo "===== System Update Completed Successfully ====="
