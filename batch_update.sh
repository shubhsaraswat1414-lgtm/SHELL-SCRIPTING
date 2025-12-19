#!/bin/bash
# Batch Update Script - Shubh Sarawagi
# Purpose: Automatically update configuration files by replacing keywords,
# inserting notes, appending summaries, deleting old/deprecated lines,
# and previewing the final file.

echo "Batch update starting..."

# -----------------------------
# 1. Replace multiple keywords
# -----------------------------
# Define old:new replacements in an array
declare -A replacements=(
    ["admin"]="shubh"
    ["false"]="true"
    ["guest"]="user"
    ["debug"]="release"
)

# Loop through each replacement and apply it to config.txt
for key in "${!replacements[@]}"; do
    sed -i "s/$key/${replacements[$key]}/g" config.txt
done

# -----------------------------
# 2. Insert multiple notes at the top
# -----------------------------
notes=(
    "# Updated configuration file"
    "# Maintained by Shubh Saraswat"
    "# Version 1.0"
)

for ((i=${#notes[@]}-1; i>=0; i--)); do
    sed -i "1i ${notes[i]}" config.txt
done

# -----------------------------
# 3. Append summary at the end
# -----------------------------
summary="# Summary: File updated successfully on Oct 8, 2025"
sed -i "\$a $summary" config.txt

# -----------------------------
# 4. Delete old or deprecated lines
# -----------------------------
sed -i '/deprecated/d' config.txt

# -----------------------------
# 5. Preview final file
# -----------------------------
echo "Preview of updated file:"
cat config.txt

echo "Batch update completed successfully."
