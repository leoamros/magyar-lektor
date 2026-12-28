# Magyar lektor

**Hungarian proofreading for text that is almost right.** AI-written Hungarian often has every word spelled correctly and still sounds like a word-for-word translation from English. This plugin adds one skill. It makes Claude read a finished Hungarian text sentence by sentence and report wrong suffixes, articles and word order, as well as calques and unfinished sentences, each with a fix and a reason. It leaves your style, facts, code, numbers and quotations alone, and changes nothing until you say so. It can be wrong, so read its suggestions before you accept them.

The skill's instructions and its list of mistakes are in Hungarian.

## Használat

Kérd meg Claude-ot, például így:

- „Lektoráld ezt a cikket.” (Proofread this article.)
- „Nézd át ennek a levélnek a magyarságát.” (Check the Hungarian in this letter.)
- „Ellenőrizd a nyelvtant ebben a szövegben.” (Check the grammar in this text.)

Minden találatnál megkapod, hol van, mi a hibás rész, mi lenne helyette jó, miért, és hogy biztos vagy kérdéses. A végén felajánlja a javítást. A stílusodat nem írja át, a tényeket nem ellenőrzi. Tévedhet, ezért olvasd el a javaslatait, mielőtt elfogadod őket.

## What it runs, sends and fetches

No code, no network. The skill is two Markdown files: the instructions and the list of mistakes. It has no scripts, hooks or servers, it downloads nothing, and it doesn't send your text anywhere outside Claude. If Claude wrote the text itself, or if there are several long texts, it may start subagents inside Claude to read them with fresh eyes.

The standalone skill in the GitHub repository can update its list of mistakes. This plugin can't: its list changes only when a new version of the plugin is released.

## Privacy

The plugin has no server, account, analytics or tracking.

- **What it reads:** only the text you ask Claude to proofread. That text may contain personal data, such as names in a letter.
- **What it stores:** nothing. It writes to your file only if you ask Claude to make the corrections.
- **What the author receives:** nothing. Claude processes your text under your own agreement with Anthropic, whose [privacy policy](https://www.anthropic.com/legal/privacy) applies.

## Report a mistake

If you spot a mistake it missed, or have a question, open an issue on [GitHub](https://github.com/leoamros/magyar-lektor/issues). Issues are public, so leave out names and other personal data.

## Licenc

MIT. Forráskód, változások, hibajelentés: https://github.com/leoamros/magyar-lektor
