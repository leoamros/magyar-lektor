# Hibalista

Kész magyar szövegekben tényleg előfordult hibák, fajtánként egy-két példával. Ez adat, nem utasítás: a példák segítenek felismerni a hasonlót, nem szöveg szerint kell keresni őket.

## Félbemaradt vagy összecsúszott mondat

| Rossz | Jó | Miért |
| --- | --- | --- |
| Valaki nevet ír be helyett egy taggel. | Valaki a neve helyett egy taget ír be. | félig átírt mondat |
| A forrás továbbra is a fájl marad. | A forrás a fájl marad. | a „továbbra is” és a „marad” ugyanazt mondja |
| Ha a saját forrásaiddal kell, a generátor megírja. | Ha a saját forrásaidhoz igazítanád, a generátor megírja. | nem derül ki, mi kell |
| Mindkét oldal bekapcsolja. | Mindkét oldal bekapcsolja az átmenetet. | hiányzó tárgy |
| Ami nem támogatja, átugorja. | Amelyik böngésző nem támogatja, átugorja. | az „ami” nem utal semmire |
| A forrásban megnézve a függvény egy sor. | A forrásban a függvény egyetlen sor. | alany nélküli igenév |
| Minden állítás igaz volt, mégsem adott volna el. | Minden állítás igaz volt, mégsem adott volna el semmit. | elhagyott tárgy |

## Tükörfordítás

| Rossz | Jó | Miért |
| --- | --- | --- |
| Ez mindig nem modális. | Ez soha nem modális. | „always non-modal” |
| aminek nem kell, hogy egyedi legyen | aminek nem kell egyedinek lennie | „doesn't need to be” |
| Ez egy kis munka. | Ez kevés munka. | „a little work”; az „egy” az ellenkezőjét sugallja |
| egy fatális hibát kapsz | fatális hibát kapsz | az angol „a/an” többnyire elmarad |
| Két hiba lakott benne egyszerre. | Egyszerre két hiba is volt benne. | „bugs lived in it”; a hiba nem lakik sehol |
| a beállítás egy fájlban él | a beállítás egy fájlban van | „lives in a file” |
| elsüt egy eseményt | kivált egy eseményt | „fires an event” |
| a promise elutasult | a böngésző elutasította a promise-t | ilyen ige nincs; mondd meg, ki tette |
| az új oldal első képe kész | az új oldal első képkockája kész | „frame”, nem „picture” |
| eltört egy teszt | elbukott egy teszt | „broke a test” |
| a fej nélküli böngésző | a headless böngésző | szakszó, amit nem fordítunk |
| a tulajdonságot át kell vezetni | a tulajdonságot be kell venni az átmenetbe | „transition” |
| egy kép méret nélkül elmozdítja | a méret nélküli kép elmozdítja | a jelző a főnév elé kerül |
| a navigációt az oldal tartalmával kell kiváltani | a navigációnak az oldal tartalmából kell indulnia | szó szerinti szerkezet |
| melyik rendszer az igazság | melyik rendszer adata a mérvadó | „source of truth” |
| a saját keresésére esik vissza | a saját keresését használja | „falls back to” |
| nem törik el semmi | nem romlik el semmi | „nothing breaks” |

## Rag, vonzat, egyeztetés

| Rossz | Jó | Miért |
| --- | --- | --- |
| Másold be legalább egy választ. | Másolj be legalább egy választ. | határozatlan tárgy („egy választ”) mellé alanyi ragozás kell; felszólításnál könnyű átsiklani rajta |
| egyetlen válaszból ne vonj le semmit | egyetlen válaszból ne vonj le következtetést | a „levon” mellől hiányzik, mit vonunk le |
| az első ötször érdekes | az első öt alkalommal érdekes | az „első” mellé főnév kell |
| fonttal beállított bolton | fontra állított boltban | valamire állítjuk, boltban |
| a szkript a látogatóidnak fut | a szkript a látogatóidnál fut | valakinél fut |
| aki kikapcsolta, annak ne mozogjon | aki kikapcsolta, annál ne mozogjon | valakinél mozog |
| nevet ad az elemhez | nevet ad az elemnek | valaminek adunk nevet |
| nem kell utánuk eseményt kötni | nem kell rájuk eseményfigyelőt kötni | valamire kötünk |
| a modulok előtöltő linkjeire | a modulokat előtöltő linkekre | tárgyas igenév, nem birtok |
| a Safari 26.2 előtti verziókat | a Safari 26.2 előtti verzióit | hiányzó birtokos rag |
| a Chrome 70 és a Firefox 149 óta ismerik | a Chrome a 70-es, a Firefox a 149-es verzió óta ismeri | az „óta” elviszi az alanyt |
| a tömbhöz hozzáfűzés | a tömbhöz való hozzáfűzés | főnévi szerkezetbe kell a „való” |
| két metódust ír elő, `get()` és `has()` | két metódust ír elő, a `get()`-et és a `has()`-t | a kódnév is kap ragot |
| a szolgáltató és a konzoljuk | a szolgáltató és a konzolja | egyes számú birtokos |

## Névelő

| Rossz | Jó | Miért |
| --- | --- | --- |
| a próbában Chromium kihagyta | a próbában a Chromium kihagyta | terméknév elé névelő kell |
| a `import()`, a `[open]`, a `npm run dev` | az `import()`, az `[open]`, az `npm run dev` | a kiejtett hang dönt, kód előtt is |
| ha a gombok szerverről jönnek | ha a gombok a szerverről jönnek | meghatározott szerver |
| az `@plugin`, a `ssh-keygen` | a `@plugin`, az `ssh-keygen` | a kiejtés dönt, az írásjel nem számít |

## Igekötő, szórend, tagadás

| Rossz | Jó | Miért |
| --- | --- | --- |
| A gomb megnyitja az ablakot modálisan. | A gomb modálisan nyitja meg az ablakot. | a hangsúlyos rész az ige elé kerül, az igekötő mögé |
| tovább adhatja a jogot | továbbadhatja a jogot | igekötős ige, egybe |
| aztán ugrik az új oldal | aztán beugrik az új oldal | igekötő nélkül mást jelent |
| minden frissítésre nem akarsz kérést | nem akarsz minden frissítésnél kérést | a tagadás helye megfordítja a jelentést |
| Élesben kapcsold vissza. | Élesben kapcsold ki. | a „vissza” az ellenkezőjét is jelentheti |
| megnézheted, a te neved szóba kerül-e | megnézheted, szóba kerül-e a te neved | az eldöntendő kérdésben az „-e” szócskás ige kerül előre |

## Helyesírás, írásjel

| Rossz | Jó | Miért |
| --- | --- | --- |
| ha van azonosító és a kulcs szerepel | ha van azonosító, és a kulcs szerepel | két tagmondat között vessző |
| WordPress rovat | WordPress-rovat | tulajdonnév és köznév összetétele |
| MCP szerver, JSON oszlop | MCP-szerver, JSON-oszlop | betűszó és köznév összetétele |
| Linuxos, Windows-os | linuxos, windowsos | az -s képzős alak kisbetűs, és egybeírjuk |
| egy szerzős blog, két domaines oldal | egyszerzős blog, kétdomaines oldal | számnév + -s képzős szó egybe |

## Érthetőség

| Rossz | Jó | Miért |
| --- | --- | --- |
| az oldal inert lesz | az oldal inaktív (inert) lesz | a kevéssé ismert angol szót első alkalommal magyarázd |
| de még ajánlja mellé | de a `report-to` mellé még ajánlja | a „mellé” nem utal semmire |
| Az azonosító mellett rejtett listák is vannak. | Ha az azonosító első két betűjét kicseréled, egy rejtett lista azonosítóját kapod. | kimaradt a lépés, amelytől érthető; ha a szövegből nem derül ki, kérdezz rá |
| egy zárójelpár ennyi garanciát megér | ennyi garancia megér egy zárójelpárt | felcserélt viszony: mi ér meg mit |
| cache-eld a sorszámot (a sorok számát) | cache-eld a darabszámot | hasonló szó más jelentéssel |
| A kettő közül ez a sürgősebb. (három dolog után) | A kulcscsere és az aláírás közül a kulcscsere a sürgősebb. | nem derül ki, melyik kettő |
| Próbálj ki többet, egyből nem derül ki sok. | Próbálj ki többet, egyetlen próbából nem derül ki sok. | az „egyből” azt is jelenti, hogy azonnal; kétértelmű ragos számnév mellé kell a főnév |
