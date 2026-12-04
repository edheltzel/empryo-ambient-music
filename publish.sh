#!/bin/sh
set -eu
cd "$(dirname "$0")"
for s in player menu settings; do
    if [ ! -f "screenshots/$s.png" ]; then
        echo "Missing screenshots/$s.png - add it, then run this again."
        exit 1
    fi
done
jq '.state.playing = false | .state.style = "deep-drift" | .state.volume = 30 | .state.custom = []' "$HOME/.empryo/morphs/ambient-music.json" > ambient-music.json
owner=$(gh api user -q .login)
sed -i.bak "s|OWNER/empryo-ambient-music|$owner/empryo-ambient-music|" README.md && rm -f README.md.bak
[ -d .git ] || git init -b master
git add ambient-music.json README.md LICENSE publish.fish publish.sh screenshots
git diff --cached --quiet || git commit -m "feat(morph): ambient music morph v0.4.0"
git rev-parse -q --verify refs/tags/v0.4.0 >/dev/null || git tag -m "v0.4.0" v0.4.0
gh repo create empryo-ambient-music --public --source . --description "Ambient music morph for Empryo" --push
git push origin v0.4.0
echo "Install line: $owner/empryo-ambient-music/ambient-music.json"
