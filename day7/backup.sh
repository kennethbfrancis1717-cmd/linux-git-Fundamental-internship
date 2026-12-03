#!/bin/bash
# backup.sh - create a dated backup of a folder and report status
# Usage: ./backup.sh <source_folder> [backup_root]

# 1. Check arguments
if [ $# -lt 1 ]; then
    echo "Usage: $0 <source_folder> [backup_root]"
    exit 1
fi

SOURCE="$1"
BACKUP_ROOT="${2:-$HOME/internship/day7/backups}"   # default if 2nd arg missing
DATE=$(date +%Y-%m-%d_%H-%M-%S)
DEST="$BACKUP_ROOT/backup_$DATE"

# 2. Check the source exists
if [ ! -d "$SOURCE" ]; then
    echo "ERROR: source folder '$SOURCE' does not exist"
    exit 2
fi

# 3. Create the destination
mkdir -p "$DEST"
if [ $? -ne 0 ]; then
    echo "ERROR: could not create $DEST"
    exit 3
fi

# 4. Copy the files
cp -r "$SOURCE"/. "$DEST"/
if [ $? -eq 0 ]; then
    COUNT=$(find "$DEST" -type f | wc -l)
    echo "SUCCESS: backed up $COUNT file(s)"
    echo "From: $SOURCE"
    echo "To:   $DEST"
    exit 0
else
    echo "ERROR: copy failed"
    exit 4
fi
