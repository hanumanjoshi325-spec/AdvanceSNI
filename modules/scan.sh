#!/bin/bash

clear
echo "========== Host Scanner =========="
read -p "Enter Domain or IP: " target

if [ -z "$target" ]; then
    echo "No input!"
    exit
fi

echo "Scanning $target..."
pkg install nmap -y > /dev/null 2>&1
nmap -Pn $target

echo ""
read -p "Press Enter to go back..."
bash main.sh
