#!/bin/bash
# Author: Naman Kataria
if [ $# -eq 0 ]; then
  echo "Usage: ./backup.sh <folder>"
  exit 1
fi
if [ ! -d "$1" ]; then
  echo "Error: folder '$1' does not exist."
  exit 1
fi
DEST=~/DeveloperPortfolio_Backups
mkdir -p "$DEST"
TS=$(date +%Y-%m-%d_%H-%M-%S)
FILE="$DEST/backup_$TS.tar.gz"
if tar -czf "$FILE" "$1" 2>/dev/null; then
  SIZE=$(du -h "$FILE" | cut -f1)
  echo "Backup successful: $(basename "$FILE") ($SIZE)"
  echo "$TS - SUCCESS - $(basename "$FILE")" >> "$DEST/backup.log"
else
  echo "Backup failed."
  echo "$TS - FAILED - $1" >> "$DEST/backup.log"
  exit 1
fi
