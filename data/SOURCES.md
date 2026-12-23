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

- 8 verses fit neither meter exactly. We compared them with the [critical edition](https://gretil.sub.uni-goettingen.de/gretil/1_sanskr/2_epic/mbh/ext/bhgce__u.htm) (the BORI edition of the Mahabharata, as GRETIL holds it), counted the same way: 700 verses, of which 644 are shlokas, 51 are trishtubhs and 5 are neither.

  - The same 5 have a longer line there too, with the same counts: 2:6 (24 + 22), 2:29 (23 + 22), 8:10 (22 + 23), 11:1 (17 + 16) and 15:3 (23 + 22).

  - The other 3 are slips of this copy; there they have 16 + 16. 5:8 has 1 syllable too many in श्रृणवन् (there शृण्वन्). 17:23 lacks the opening Om. 17:25 lacks the last syllable, मोक्षकाङ्क्षि (there मोक्षकाङ्क्षिभिः).

- In 1:21 and 1:28 it prints "Arjuna said" at the head of the verse. The edition of Ramanuja's commentary we cite ([Ramakrishna Math](https://archive.org/details/wxfw_ramanuja-gita-bhashya-with-translation-by-swami-adidevanand-ramakrishna-math)) prints it in the middle of both verses, after half a verse of Sanjaya. So Lean counts both verses for Arjuna.

- The [often quoted count](https://en.wikipedia.org/wiki/Bhagavad_Gita) of the speakers (574, 84, 41 and 1) is for 700 verses. Leave out 13:1 and give the 2 half verses back to Sanjaya, and Arjuna's 86 becomes 84 and Sanjaya's 40 becomes 41.

- 25 verses hold a vowel sign typed 1 letter too early (निश्िचतं for निश्चितं), 26 times in all. The number of syllables stays the same.

Readings are our own paraphrases; each names its source and links to it in `data/readings/`.
