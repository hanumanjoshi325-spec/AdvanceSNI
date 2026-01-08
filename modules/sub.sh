#!/bin/bash

clear
echo "========== Subdomain Finder =========="
read -p "Enter Domain: " domain

if [ -z "$domain" ]; then
    echo "No input!"
    exit
fi

echo ""
echo "Scanning subdomains for $domain..."
curl -s "https://api.hackertarget.com/hostsearch/?q=$domain"

echo ""
read -p "Press Enter to go back..."
bash main.sh
