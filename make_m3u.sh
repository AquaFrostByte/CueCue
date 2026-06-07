#!/bin/bash

echo "Generating .m3u playlists for your multi-disc games..."
echo

# Enable nullglob so the loop safely exits if no matching files are found
shopt -s nullglob

# Loop through every file that ends with " (Disc 1).chd"
for file in *" (Disc 1).chd"; do

    # Extract the base name by stripping " (Disc 1).chd" from the end
    basename="${file% (Disc 1).chd}"
    m3u_file="${basename}.m3u"

    # Delete the old .m3u file if it already exists to prevent duplicate lines
    if [[ -f "$m3u_file" ]]; then
        rm "$m3u_file"
    fi

    # Find all discs belonging to this game and write their filenames to the .m3u
    # Bash automatically sorts wildcards alphabetically
    for disc in "${basename}"\ \(Disc\ *\).chd; do
        echo "$disc" >> "$m3u_file"
    done

    echo "Created playlist: $m3u_file"
done

echo
echo "All done!"
