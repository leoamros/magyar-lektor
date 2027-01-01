# magyar-lektor

Skill AI-ügynököknek (Claude Code és más, `SKILL.md`-t olvasó eszközök): magyar szövegek nyelvi lektorálása.

Az AI által írt magyar szöveg sokszor nyelvtanilag majdnem jó, mégis megakad rajta az ember. „Ez mindig nem modális.” „Az első ötször érdekes.” „Egy fatális hibát kapsz.” Ez a skill ezeket keresi: a tükörfordítást, a rossz ragot és vonzatot, a hiányzó névelőt, a félbemaradt mondatot.

## Telepítés

```sh
npx skills add leoamros/magyar-lektor
```

Vagy másold a `skills/magyar-lektor` mappát a `~/.claude/skills` alá.

A lektor a [Claude bővítménytárában](https://claude.ai/customize/plugins/id/1054c56b-25e0-4204-aeec-4f0db916e3cb%40anthropic-plugin-directory?via=directory) is fent van. Onnan parancs nélkül telepítheted, csak be kell lépned a Claude-fiókodba. A szabályai ugyanazok, de a hibalistája nem magától frissül, hanem a bővítmény új verziójával, és a saját példáidat nem jegyzi fel.

## Használat

Kérd meg az ügynököt: „lektoráld ezt a cikket”, vagy Claude Code-ban `/magyar-lektor cikk.md`.

A szöveget lehetőleg egy friss ügynök olvassa át, amelyik nem látta, hogyan készült, mert aki írta, az átsiklik a saját hibáin. Minden találathoz megkapod, hol van, mi volt, mi lett, miért, és hogy biztos vagy kérdéses. A végén felajánlja a javítást: kijavíthat mindent, vagy csak az elütéseket és a helyesírást.

Az üres, gépies fordulatokra („Ez nem egy eszköz, ez egy szemlélet.”) csak rákérdez, legfeljebb ötre szövegenként. A stílusodat nem írja át, a tényeket nem ellenőrzi, a kódhoz, számokhoz és idézetekhez nem nyúl.

## Mennyire jó?

A [dev.leoamros.com](https://dev.leoamros.com) 31 cikkén próbáltam ki 2026 decemberében. Az első négyen még hibalista nélkül futott, és az előzőleg kézzel javított hibák nagy részét magától megtalálta. A másik 27 cikkben 201 találata volt, ebből 182 került be változtatás nélkül. Tévedni ezért tud: a javaslatait olvasd el, mielőtt elfogadod.

## A hibalista

A [hibalista](skills/magyar-lektor/references/hibalista.md) kész szövegekben tényleg előfordult hibákból készült: rövid szabályok, mindegyik mellett egy-két példával. A skill hetente egyszer, használat közben megnézi, van-e belőle újabb, és letölti. Mást nem tölt le, és semmit nem küld el. A saját, helyi példáidat a `references/sajat.md` fájlba írja, azt a frissítés nem bántja. Ha a skillt újratelepíted, előtte mentsd el.

Találtál olyat, ami hiányzik? [Küldd be](https://github.com/leoamros/magyar-lektor/issues/new?template=hiba.yml): mi volt rossz, mi a jó, és miért. Minden beküldést átnézek, magától semmi nem kerül a listába.

## In English

**Hungarian proofreading skill for AI agents.** AI-written Hungarian is often almost right: every word is spelled correctly, but the sentence is a word-for-word translation from English. This skill makes a fresh agent reread the text sentence by sentence and report wrong suffixes, articles and word order, calques and unfinished sentences, each with a fix and a reason. It leaves your style, code, numbers and quotations alone. The instructions and the shared list of mistakes are in Hungarian. The skill is also available [as a plugin](https://claude.ai/customize/plugins/id/1054c56b-25e0-4204-aeec-4f0db916e3cb%40anthropic-plugin-directory?via=directory) in Claude's plugin directory (Claude account required).

```sh
npx skills add leoamros/magyar-lektor
```

## Változások

A skill hibalistája magától frissül, az új szabályokhoz telepítsd újra. A bővítménynél mindkettő az új verzióval érkezik.

### 2027. január 1.

- **Kettőspont és link az ige helyett.** Egy összesítő cikkben ez állt: „Mit kell tenni, és mit, ha gyanús, hogy már jártak nálad: külön cikkben írtam le.” A lektor átengedte, a szerző vette észre.

### 2026. december 28.

- **Bővítményként is telepíthető** a Claude bővítménytárából. A bővítmény a skillből készül, ezért minden új szabály abba is bekerül.
- **Hármas a ritmus kedvéért.** A lektor rákérdez, ha egy felsorolás harmadik tagja csak a lendület miatt került oda. Egy cikkben ez állt: „Konstanst is tehetsz bele, interfészt is megvalósíthat, és statikus metódusa is lehet”, pedig a harmadikról a cikk sehol nem beszélt. A valódi hármast nem bántja.
- **Dupla rag.** Ami már ragozott, nem kap még egyet. Egy cikkben „a »mindent vagy semmit«-et adja” maradt benne, a szerző vette észre.

### 2026. december 27.

- **A hibalista szabályokká alakítva.** 154 példából 52 szabály lett, a skill a listával együtt fele akkora. Egy próbaszövegen 32 találata volt, a régi, hosszú listával 31, és egy kivételével mindent megtalált, amit a régi.
- **A listát végig el kell olvasnia.** A régi olyan hosszú volt, hogy az egyik lektor levágva látta, és a közepe kimaradt.
- **A lektor a saját javaslatait is kimondja.** Egy félreérthető mondat helyett azt javasolta, hogy „négy hógolyóból egy jegeset dobhatsz”. A hibát megoldotta, de így senki nem beszél.
- **A bevezető és az összefoglaló magában is megáll?** Egy hír összefoglalója a cikk nélkül ment ki Discordra, és nem derült ki belőle, mit jelent az angol szó az elején.
- **6 új példa a hibalistában**, ugyanebből a hírből.

### 2026. december 26.

- **Körülírás egyszerű ige helyett.** A lektor jelzi, ha egy szabály vagy leírás kerülő úton mond el valamit. Egy lektorált játékleírásban bent maradt, hogy „nem sikerül teljesíteni”, pedig csak annyi: „elrontod”.
- **Hosszú jelző és szótárból fordított szakszó.** Mindkettő nyelvtanilag hibátlan volt, ezért csúszott át.
- **4 új példa a hibalistában**, ugyanebből a szövegből.

### 2026. december 25.

- **Külön kör az igéknek.** Minden igénél megnézi a tárgyát és a ragozását, a gombokon és a hibaüzenetekben is. Egy „másold be egy választ” két átnézésen is átcsúszott.
- **Szöveg a kódban.** A sablonok változós mondatait valódi értékekkel összerakva olvassa el.
- **4 új példa a hibalistában**: „másold be egy választ”, „ne vonj le semmit”, a kétértelmű „egyből”, és az „-e” szócskás ige helye a mondatban. Egy kész, lektorált oldalon maradtak bent.
- **Új csoport a hibalistában: „Nyelvtanilag jó, mégis sánta”**, 52 példával.
- **Új csoport a hibalistában: „Papírízű, hivatali fordulat”**, 10 példával.
- **Kötőszópróba.** Minden „de”, „pedig”, „tehát” és hasonló kötőszó mellett megnézi, tényleg van-e ellentét, ok vagy következmény a két állítás között.
- **Az indokok ellenőrzése.** Ha a szöveg indokokat sorol fel, a lektor mindegyiknél megnézi, tényleg az állítás mellett szól-e, és nem mond-e ellent neki a szöveg egy másik része.
- **Darabszám.** A „mindkettő”, „mindhárom” és hasonló szavak előtt megszámolja, hány dologról volt szó. Egy cikkben kettő után „mindhárom” állt.
- **17 új példa a hibalistában**: főleg vonzat, egyeztetés és félreérthető visszautalás. Több mint száz régebbi cikk újraolvasásakor kerültek elő.
- **Ismétlődés az egész szövegben.** A végén megszámolja a visszatérő fordulatokat. Az egyik cikkben két egymás utáni bekezdés is ugyanazzal a „de ne…” intéssel zárult, és mondatonként olvasva ez senkinek nem tűnt fel.
- **A lektort nem lektoráljuk.** A biztos javításai szó szerint kerülnek a szövegbe. Ha valamiért mégis más lesz belőle, azt a mondatot a lektor újra megnézi. A hibalistában szereplő „napi szerelés nélkül” is úgy született, hogy a lektor javaslatát utólag lerövidítettük.
- **Külön kör a rövid szövegeknek.** A táblázatok celláit, az alcímeket és a listákat külön is végigolvassa, és mindegyik mellé leírja, hogyan mondaná ugyanezt valaki szóban. Ami ettől messze van, az sánta, akkor is, ha nyelvtanilag hibátlan. A folyó szövegen is elvégzi ezt a próbát, mondatonként. Három cikkben két teljes átnézés után is maradt 19 olyan mondat vagy felirat, amelyet senki nem mondana így.

### 2026. december 24.

- **Felajánlja a javítást.** Az átnézés végén megkérdezi, beírja-e a biztos javításokat, vagy csak az elütéseket és a helyesírást. Régi, személyes hangú cikkeknél kellett: ott az elütés javítható, a szerző mondatai maradnak.
- **„Mond valamit?” kérdés.** Rákérdez az üres, gépies mondatokra. Egy nyelvtanilag hibátlan szöveg is lehet üres, és ezt addig nem vette észre.
- **13 új példa a hibalistában.** 51 megjelent cikk lektorálásakor kerültek elő.
- **Angol leírás**, hogy az is megtalálja, aki angolul keres magyar lektort.
- **3 új példa a hibalistában**, köztük a „hiba lakott benne”. Olvasás közben akadtam meg rajtuk, a lektor még átengedte őket.
- **Első változat**, 40 példával. Azért készült, mert az AI magyar mondatai sokszor majdnem jók, és a helyesírás-ellenőrző ezeket nem jelzi.

## Licenc

MIT
