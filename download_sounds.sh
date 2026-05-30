#!/bin/bash
cd /home/evan/resources/zoom/sounds

SOUNDS=(
    "to_be_continued:to be continued jojo sound effect short"
    "windows_xp:windows xp shutdown sound effect"
    "anime_wow:anime wow sound effect"
    "run:run meme awolnation sound effect short"
    "oh_no:oh no tiktok sound effect"
    "sus:among us sus sound effect"
    "yeet:yeet sound effect"
    "hello_darkness:hello darkness my old friend sound effect short"
    "taco_bell:taco bell sound effect"
    "what_the_dog:what the dog doing sound effect"
    "recording:this call is being recorded sound effect"
    "deal_with_it:deal with it glasses sound effect"
    "crickets:cricket silence awkward sound effect"
    "dun_dun_dun:dun dun dun dramatic sound effect"
)

for item in "${SOUNDS[@]}"; do
    name="${item%%:*}"
    query="${item#*:}"
    if [ ! -f "${name}.mp3" ]; then
        echo "Downloading: $name"
        yt-dlp -x --audio-format mp3 -o "${name}.%(ext)s" "ytsearch1:${query}" 2>&1 | tail -2
    fi
done

echo "Done downloading!"
echo ""
echo "Now compressing all mp3s for web..."

for f in *.mp3; do
    size=$(stat -c%s "$f")
    if [ "$size" -gt 200000 ]; then
        echo "Compressing $f ($(($size/1024))KB)"
        ffmpeg -y -i "$f" -b:a 64k -ac 1 "${f%.mp3}_small.mp3" 2>/dev/null
        mv "${f%.mp3}_small.mp3" "$f"
    fi
done

echo "All sounds ready!"
ls -lh *.mp3
