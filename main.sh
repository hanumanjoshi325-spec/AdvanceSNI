#!/bin/bash

clear

# Colors
yellow="\e[33m"
green="\e[32m"
cyan="\e[36m"
reset="\e[0m"

# Banner
figlet "AdvanceSNI v1.0"

# Info Panel
echo -e "$yellow====================================$reset"
echo -e "$green OS      : $(uname)"
echo -e " Date    : $(date +%Y-%m-%d)"
echo -e " Time    : $(date +%H:%M:%S)"
echo -e " Country : India$reset"
echo -e "$yellow====================================$reset"

echo ""
echo -e "$cyan[1] Subdomain Finder"
echo -e "[2] Scanner"
echo -e "[3] Extract IP"
echo -e "[4] Update Tool"
echo -e "[5] Exit$reset"
echo ""

read -p "Choose Option: " opt

case $opt in
    1) bash modules/sub.sh ;;
    2) bash modules/scan.sh ;;
    3) bash modules/extract.sh ;;
    4) bash modules/update.sh ;;
    5) exit ;;
    *) echo "Invalid Option" ;;
esac
