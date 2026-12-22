<!-- SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com> -->
<!-- SPDX-License-Identifier: LicenseRef-Solarity-AI-Use -->
# Sources

Each text is pinned: `tools/pin.py` compares its SHA-256 hash with this page and `data/SHA256SUMS`. `python3 data/fetch.py` downloads both sources again and compares them with the pinned files.

| File | Text | Taken from | License | SHA-256 |
| --- | --- | --- | --- | --- |
| data/text/sanskrit.tsv | Bhagavad Gita, Sanskrit in Devanagari, 18 chapters, 701 verses | [gita/gita](https://github.com/gita/gita/blob/c6fce39595445768876ddbb8d1268a9c935e1d2b/data/verse.json), commit c6fce39 | [The Unlicense](https://github.com/gita/gita/blob/c6fce39595445768876ddbb8d1268a9c935e1d2b/LICENSE) (dedicated to the public domain) | 1e0dd729afeb4ea4ceaa527e0f012bc50ecf0d6ac987913aa83f55fd39e3f98e |
| data/text/arnold-1885.tsv | The Song Celestial, English verse by Edwin Arnold, 1885, 18 chapters, 2,721 lines | [Project Gutenberg 2388](https://www.gutenberg.org/ebooks/2388) | Public domain in the United States | e72ecb2f4ecac5797554ac0f825bf921491cbe21236ce54c8d75f0337081120e |

What was changed:

- Sanskrit: each verse is 1 line, `gita <chapter>:<verse>`, a tab, then the verse. A run of spaces and line breaks became 1 space. The letters are untouched, spelling slips of the source included.

- English: each printed line is 1 line, `gita <chapter>:<line>`. The preface, the contents and the notes after the poem are left out. Arnold's poem has no verse numbers, so the 2 texts are not paired verse by verse.

What this edition does that others do not:

- It prints the opening question of chapter 13, so chapter 13 has 35 verses and the text 701. Editions without it count 700.

- 5:8, 17:23 and 17:25 differ by 1 syllable from the usual printed text. [docs/what-is-proven.md](../docs/what-is-proven.md) lists the 8 verses that do not fit a meter exactly.

Readings are our own paraphrases; each names its source and links to it in `data/readings/`.
