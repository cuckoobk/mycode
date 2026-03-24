#!/bin/bash

# This script converts all .mp4 files in the current directory to .mp3 using FFmpeg,
# keeping the same filename except for the extension.

for file in *.mp4; do
    if [ -f "$file" ]; then
        basename="${file%.*}"
        ffmpeg -i "$file" "$basename.mp3"
    fi
done
