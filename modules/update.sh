#!/bin/bash

clear
echo "========== Update Tool =========="

if [ ! -d .git ]; then
    echo "Tool not installed via git clone"
    echo "Update not available"
else
    echo "Updating tool..."
    git pull
fi

echo ""
read -p "Press Enter to go back..."
bash main.sh
