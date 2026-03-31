#!/bin/bash
# Script 3: Disk and Permission Auditor

DIRS="/etc /var/log /home /usr/bin /tmp"

echo "Directory Audit Report"
echo "----------------------"

for DIR in $DIRS; do
    if [ -d "$DIR" ]; then
        PERMS=$(ls -ld "$DIR" 2>/dev/null | awk '{print $1, $3, $4}')
        SIZE=$(du -sh "$DIR" 2>/dev/null | cut -f1)

        # Handle empty values safely
        [ -z "$SIZE" ] && SIZE="Permission Denied"

        echo "$DIR => Permissions: $PERMS | Size: $SIZE"
    else
        echo "$DIR does not exist on this system"
    fi
done

# Check Git config directory
GIT_CONFIG="$HOME/.gitconfig"

echo ""
echo "Git Configuration Check:"
if [ -f "$GIT_CONFIG" ]; then
    ls -l "$GIT_CONFIG"
else
    echo "Git config file not found"
fi
