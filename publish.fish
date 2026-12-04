cd (dirname (status filename)); or exit 1
for s in player menu settings
    if not test -f screenshots/$s.png
        echo "Missing screenshots/$s.png - add it, then run this again."
        exit 1
    end
end
jq '.state.playing = false | .state.style = "deep-drift" | .state.volume = 30 | .state.custom = []' ~/.empryo/morphs/ambient-music.json > ambient-music.json; or exit 1
set owner (gh api user -q .login); or exit 1
sed -i '' "s|OWNER/empryo-ambient-music|$owner/empryo-ambient-music|" README.md
test -d .git; or git init -b master
git add ambient-music.json README.md LICENSE publish.fish publish.sh screenshots
git diff --cached --quiet; or git commit -m "feat(morph): ambient music morph v0.4.0"; or exit 1
git rev-parse -q --verify refs/tags/v0.4.0 >/dev/null; or git tag -m "v0.4.0" v0.4.0; or exit 1
gh repo create empryo-ambient-music --public --source . --description "Ambient music morph for Empryo" --push; or exit 1
git push origin v0.4.0; or exit 1
echo "Install line: $owner/empryo-ambient-music/ambient-music.json"
