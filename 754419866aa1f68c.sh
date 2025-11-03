#!/bin/bash

# Script to create a backup of a file with a random name
# Usage: ./backup_script.sh <file_to_backup>

if [ $# -ne 1 ]; then
    echo "Usage: $0 <file_to_backup>"
    exit 1
fi

file_to_backup="$1"

if [ ! -f "$file_to_backup" ]; then
    echo "Error: File '$file_to_backup' does not exist."
    exit 1
fi

# Generate a random suffix using openssl
random_suffix=$(openssl rand -hex 8)

# Extract the directory and base name of the original file
dir=$(dirname "$file_to_backup")
basename=$(basename "$file_to_backup")

# Create the backup file name with random suffix
backup_name="${dir}/backup_${basename}_${random_suffix}"

# Create the backup
cp "$file_to_backup" "$backup_name"

echo "Backup created: $backup_name"