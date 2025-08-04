#!/bin/bash
# Mini SysAdmin Toolkit

while true; do
    echo "==== Mini SysAdmin Toolkit ===="
    echo "1. Show Disk Usage"
    echo "2. Top 5 Largest Files in Current Directory"
    echo "3. Show System Uptime"
    echo "4. Exit"
    read -p "Choose an option: " choice

    case $choice in
        1) df -h ;;
        2) du -ah . | sort -rh | head -5 ;;
        3) uptime ;;
        4) echo "Goodbye!"; exit 0 ;;
        *) echo "Invalid choice. Try again." ;;
    esac
    echo ""
done

