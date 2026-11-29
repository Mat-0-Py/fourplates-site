#!/bin/bash
set -euo pipefail

# Copies the app's website screens into screens/ as WebP. Make them first in the app's repository:
#   scripts/screenshots.sh, scripts/watch-screenshots.sh, then swift scripts/frame-screenshots.swift
# which writes Screenshots/website/{light,dark}/. Needs cwebp (Homebrew's webp).
SITE=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
SOURCE="${1:-$SITE/../FitnessApp/Screenshots/website}"
names=(logger today summary history progress home-screen medal-detail watch-set watch-rest)
for appearance in light dark; do
    mkdir -p "$SITE/screens/$appearance"
    for name in "${names[@]}"; do
        cwebp -quiet -q 84 -alpha_q 100 -m 6 "$SOURCE/$appearance/$name.png" -o "$SITE/screens/$appearance/$name.webp"
    done
done
# The Watch looks the same in both appearances: keep one copy of each.
for name in watch-set watch-rest; do
    mv "$SITE/screens/light/$name.webp" "$SITE/screens/$name.webp"
    rm "$SITE/screens/dark/$name.webp"
done
du -ch "$SITE"/screens/*/*.webp "$SITE"/screens/*.webp | tail -1
