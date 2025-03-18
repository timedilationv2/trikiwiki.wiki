#!/bin/zsh

# Get sorted list of Markdown files
MD_FILES=($(ls -1 *.md | sort))
TOTAL_FILES=${#MD_FILES}

# Function to update navigation in Markdown files
update_md_file() {
    local file="$1"
    local prev="$2"
    local next="$3"

    # Define navigation bar
    NAVIGATION="\
<p align=\"center\">
  <a href=\"https://github.com/timedilationv2/trikiwiki/tree/main\" style=\"display:inline-block; padding: 10px 15px; background-color:#3498DB; color: white; text-decoration: none; border-radius: 5px;\">Home</a>
  <a href=\"${prev}\" style=\"display:inline-block; padding: 10px 15px; background-color:#E74C3C; color: white; text-decoration: none; border-radius: 5px;\">⬅ Previous</a>
  <a href=\"${next}\" style=\"display:inline-block; padding: 10px 15px; background-color:#2ECC71; color: white; text-decoration: none; border-radius: 5px;\">Next ➡</a>
</p>"

    # Remove old navigation links (if any)
    sed -i  /Home/d "$file"
    sed -i  /⬅ Previous/d "$file"
    sed -i  /Next ➡/d "$file"

    # Append navigation at the bottom
    echo "$NAVIGATION" >> "$file"
}

# Loop through all Markdown files and chain navigation
for ((i=1; i<=TOTAL_FILES; i++)); do
    FILE="${MD_FILES[i-1]}"
    PREV_FILE="https://github.com/timedilationv2/trikiwiki/blob/main/${MD_FILES[i-2]:-index.md}"
    NEXT_FILE="https://github.com/timedilationv2/trikiwiki/blob/main/${MD_FILES[i]:-index.md}"
    update_md_file "$FILE" "$PREV_FILE" "$NEXT_FILE"
done

# Commit & push changes
git add .
git commit -m "Updated navigation buttons across all Markdown files"
git push

