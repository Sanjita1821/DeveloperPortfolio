#!/bin/bash
# Author: Sanjita Guha
# Roll No: 2601630019

if [ -z "$1" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE="$1"
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
DATE=$(date +"%Y-%m-%d_%H-%M-%S")

if [ ! -d "$SOURCE" ]; then
    echo "Error: Folder does not exist!"
    exit 1
fi

mkdir -p "$BACKUP_DIR"

BACKUP_FILE="$BACKUP_DIR/backup_$DATE.tar.gz"

if tar -czf "$BACKUP_FILE" -C "$(dirname "$SOURCE")" "$(basename "$SOURCE")"; then
    FILE_SIZE=$(du -h "$BACKUP_FILE" | awk '{print $1}')
    echo "Backup created successfully!"
    echo "Filename: $(basename "$BACKUP_FILE")"
    echo "Size: $FILE_SIZE"
    echo "Backup saved at: $BACKUP_FILE"
    echo "$(date): $(basename "$BACKUP_FILE") - $FILE_SIZE" >> "$BACKUP_DIR/backup.log"
else
    echo "Error: Backup creation failed!"
    rm -f "$BACKUP_FILE"
    exit 1
fi
