#!/bin/bash

# Define a function to insert navigation into each Markdown file
update_md_file() {
    local file="\$1"
    local prev="\$2"
    local next="\$3"

    # Define the navigation bar
    NAVIGATION="\
<p align=\"center\">
  <a href=\"index.md\" style=\"display:inline-block; padding: 10px 15px; margin: 5px; background-color:#3498DB; color: white; text-decoration: none; border-radius: 5px;\">🏠 Home</a>
  <a href=\"\${prev}\" style=\"display:inline-block; padding: 10px 15px; margin: 5px; background-color:#E74C3C; color: white; text-decoration: none; border-radius: 5px;\">⬅ Previous</a>
  <a href=\"\${next}\" style=\"display:inline-block; padding: 10px 15px; margin: 5px; background-color:#2ECC71; color: white; text-decoration: none; border-radius: 5px;\">Next ➡</a>
</p>"

    # Remove old navigation if exists
    sed -i \"\" /🏠 Home/d \"\$file\"
    sed -i \"\" /⬅ Previous/d \"\$file\"
    sed -i \"\" /Next ➡/d \"\$file\"

    # Append navigation at the bottom
    echo \"\$NAVIGATION\" >> \"\$file\"
}

# Get a list of all Markdown files and chain them dynamically
MD_FILES=(\$(ls *.md | sort))
TOTAL_FILES=\${#MD_FILES[@]}

for ((i=0; i<TOTAL_FILES; i++)); do
    FILE=\"\${MD_FILES[i]}\"
    PREV_FILE=\"\${MD_FILES[i-1]:-index.md}\"
    NEXT_FILE=\"\${MD_FILES[i+1]:-index.md}\"
    update_md_file \"\$FILE\" \"\$PREV_FILE\" \"\$NEXT_FILE\"
done

git add .
git commit -m \"Updated navigation buttons across all Markdown files\"
git push

