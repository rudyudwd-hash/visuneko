#!/bin/bash
# Scanne videos/reels, videos/ads, videos/youtube et génère videos.js
# Usage : ./update-videos.sh   (à relancer après chaque ajout de vidéo)
cd "$(dirname "$0")"
esc(){ printf '%s' "$1" | sed 's/\\/\\\\/g; s/"/\\"/g'; }
section(){
  echo "  $1: ["
  for f in videos/$1/*.mp4 videos/$1/*.MP4 videos/$1/*.mov videos/$1/*.MOV videos/$1/*.webm; do
    [ -e "$f" ] || continue
    t=$(basename "$f"); t="${t%.*}"; t=$(echo "$t" | tr '_-' '  ')
    echo "    { src: \"$(esc "$f")\", title: \"$(esc "$t")\" },"
  done
  echo "  ],"
}
{
  echo "// Fichier généré par update-videos.sh – ne pas modifier à la main"
  echo "window.VIDEOS = {"
  section reels; section ads; section youtube
  echo "};"
} > videos.js
echo "videos.js mis à jour :"; grep -c 'src:' videos.js
