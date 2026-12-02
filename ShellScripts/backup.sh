#!/usr/bin/env bash
# Author: Nayasa | Roll No: 2601840005 | Section-A

if [ -z "$1" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

if [ ! -d "$1" ]; then
    echo "Error: Folder '$1' does not exist."
    exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
ARCHIVE_NAME="backup_${TIMESTAMP}.tar.gz"
ARCHIVE_PATH="${BACKUP_DIR}/${ARCHIVE_NAME}"

tar -czf "$ARCHIVE_PATH" -C "$(dirname "$1")" "$(basename "$1")"

SIZE=$(du -h "$ARCHIVE_PATH" | cut -f1)
echo "Backup created successfully: $ARCHIVE_PATH (Size: $SIZE)"

echo "[$(date '+%Y-%m-%d %H:%M:%S')] SUCCESS: Created $ARCHIVE_NAME ($SIZE) from $1" >> "${BACKUP_DIR}/backup.log"
