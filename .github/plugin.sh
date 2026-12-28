#!/bin/sh
# A plugin/skills mappát a skills mappából gyártja: ugyanaz a lektor, az önfrissítés és a saját lista nélkül,
# mert azokat a Claude bővítménytára nem engedi. A plugin/skills mappát kézzel ne szerkeszd.
set -e
cd "$(dirname "$0")/.."
from=skills/magyar-lektor
to=plugin/skills/magyar-lektor

rm -rf plugin/skills
mkdir -p "$to/references"
cp LICENSE plugin/LICENSE
cp "$from/references/hibalista.md" "$to/references/"
perl -0pe 's/<!-- csak skill -->.*?<!-- \/csak skill -->//gs' "$from/SKILL.md" > "$to/SKILL.md"

if grep -nE 'csak skill|frissit|Frissítés|sajat\.md|curl|scripts/' "$to/SKILL.md"; then
    echo "A bővítménybe olyan rész került, ami csak a skillbe való." >&2
    exit 1
fi

# A bővítménytár szavakra keres: parancs vagy webcím a skill szövegében, példának is, megállítja a verziót.
if grep -rnE 'https?://|\b(npm|npx|pnpm|yarn|pip|curl|wget|bash|sudo|git (clone|push|pull|commit))\b' "$to"; then
    echo "Parancs vagy webcím van a bővítmény szövegében: írj helyette más példát." >&2
    exit 1
fi

# Ha változott valami a legutóbbi commit óta, a verzió eggyel nő (egyszer, akárhányszor fut le).
json=plugin/.claude-plugin/plugin.json
old=$(git show "HEAD:$json" 2>/dev/null | sed -n 's/.*"version": "\(.*\)".*/\1/p')
if [ -n "$old" ] && [ -n "$(git status --porcelain -- plugin ":!$json")" ]; then
    new="${old%.*}.$((${old##*.} + 1))"
    perl -pi -e "s/\"version\": \".*?\"/\"version\": \"$new\"/" "$json"
fi
