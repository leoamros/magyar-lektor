#!/bin/sh
# Letölti a közös hibalistát, ha a helyi egy hétnél régebbi. Semmit nem küld el.
cd "$(dirname "$0")/../references" || exit 1
url="${HIBALISTA_URL:-https://raw.githubusercontent.com/leoamros/magyar-lektor/main/skills/magyar-lektor/references/hibalista.md}"

if [ -f hibalista.md ] && [ -z "$(find hibalista.md -mtime +6)" ]; then
    echo "A hibalista friss."
    exit 0
fi

if curl -fsSL --max-time 15 -o hibalista.uj "$url" && head -n 1 hibalista.uj | grep -q '^# Hibalista'; then
    mv hibalista.uj hibalista.md
    echo "A hibalista frissült."
else
    rm -f hibalista.uj
    echo "Nem sikerült frissíteni, marad a régi hibalista."
fi
