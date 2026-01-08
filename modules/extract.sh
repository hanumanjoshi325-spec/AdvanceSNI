#!/bin/bash

clear
echo "========== Extract IP =========="
read -p "Enter Domain: " domain

if [ -z "$domain" ]; then
    echo "No input!"
    exit
fi

echo "Extracting IP for $domain..."
pkg install dnsutils -y > /dev/null 2>&1
host $domain | awk '/has address/ {print $4}'

echo ""
read -p "Press Enter to go back..."
bash main.sh
