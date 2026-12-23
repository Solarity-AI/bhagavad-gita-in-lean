<p align="center"><a href="https://solarityai.com"><img src="docs/assets/solarity-ai-logo.png" alt="Solarity AI" height="44"></a></p>

# Bhagavad Gita in Lean

**Live demo:** https://solarity-ai.github.io/bhagavad-gita-in-lean/

The Sanskrit text of the Bhagavad Gita, pinned unchanged, with facts about it that Lean 4 (a proof language in which a machine checks every step) proves by counting the letters themselves. Beside it, 43 cited readings from 3 Vedanta schools on 7 topics.

> ⚠ **Draft, not yet checked by scholars.** Readings are paraphrases of their sources, shown with no verdict.

## Start

```sh
git clone https://github.com/Solarity-AI/bhagavad-gita-in-lean && cd bhagavad-gita-in-lean && bash start.sh
```

It builds the proofs and runs every check. `bash start.sh --serve` also shows the site at http://localhost:8000. You need git, Python 3.9 or newer, and Lean ([elan](https://github.com/leanprover/elan); `start.sh` prints the install line when it is missing).

## The 3 headline proofs

1. **Meter.** Lean counts the syllables of all 701 verses from their Devanagari letters: 642 verses are shlokas (16 + 16 syllables), 51 are trishtubhs (22 + 22), and exactly 8 named verses fit neither. 5 of the 8 have a longer line in the critical edition too; the other 3 are slips of the pinned copy ([which is which](data/SOURCES.md)). [Meter.lean](GitaLean/Meter.lean)

2. **Speakers.** As this edition names its speakers, Krishna speaks 574 verses, Arjuna 86, Sanjaya 40 and Dhritarashtra 1, and the 4 counts add up to the whole text. The often quoted count is 574, 84, 41 and 1 for 700 verses; [data/SOURCES.md](data/SOURCES.md) names the 3 verses behind the difference. [Speakers.lean](GitaLean/Speakers.lean)

3. **The 3 qualities.** In chapters 14, 17 and 18, 13 subjects (food, gift, knowledge and more) get 1 verse each for sattva, rajas and tamas. All 39 verses exist, each names its own quality, and none names 1 of the other 2. [Qualities.lean](GitaLean/Qualities.lean)

## What is proven, and what is not

<!-- claims:start -->
| Claim | Theorem | File | State |
| --- | --- | --- | --- |
| Of the 701 verses of this edition, 642 are shlokas (32 syllables), 51 are trishtubhs (44 syllables) and exactly 8 named verses are neither | `meter_census` | [GitaLean/Meter.lean](GitaLean/Meter.lean) | proven |
| Krishna speaks 574 verses, Arjuna 86, Sanjaya 40 and Dhritarashtra 1, as this edition names its speakers | `speaker_counts` | [GitaLean/Speakers.lean](GitaLean/Speakers.lean) | proven |
| The speakers' counts add up to all 701 verses | `speakers_add_up` | [GitaLean/Speakers.lean](GitaLean/Speakers.lean) | proven |
| In the table of 13 subjects from chapters 14, 17 and 18, all 39 verses exist, and each names its own quality and neither of the other 2 | `quality_table_filled` | [GitaLean/Qualities.lean](GitaLean/Qualities.lean) | proven |

| Claim | Why | State |
| --- | --- | --- |
| Which school reads the text rightly | Readings are shown side by side, with no verdict | not proven |
| The quarters of 8 or 11 syllables, and the pattern of long and short ones | Lean counts syllables per half verse; it does not check where a quarter ends or a syllable's weight | not proven |
| That each verse is spoken whole by 1 speaker | Lean follows the speakers' lines as this copy prints them; in 1:21 and 1:28 other editions print Arjuna's line in the middle, after half a verse of Sanjaya | not proven |
| That the table holds every subject the Gita sorts by the 3 qualities | The 13 subjects and their names are typed by hand: those that get 1 verse for each quality; faith and worship (17:2-4), 14:9 and 14:14-18 sort more inside 1 or 2 verses | not proven |
| That this edition is the oldest or best text | Lean checks the pinned letters only; editions differ, for example in the opening question of chapter 13 | not proven |
| That a paraphrase matches its source | Lean cannot read the source; each reading links to it and waits for a 2nd reader | not proven |
| That the 1885 English follows the Sanskrit verse by verse | Arnold's poem has no verse numbers, so it is pinned by chapter and line | not proven |

All 9 claims with their proofs: [docs/what-is-proven.md](docs/what-is-proven.md).
<!-- claims:end -->

## The readings

7 topics: action, devotion, knowledge, the self, duty, liberation and caste. Each topic holds readings of Advaita, Vishishtadvaita and Dvaita, in our own words, with a link to the source. Where 2 schools seem to disagree, the site shows an "apparent tension" and picks no side.

`lake exe scripture text sanskrit` prints the text as Lean holds it.

## What is inside

| Part | Where |
| --- | --- |
| The pinned texts, their hashes and licenses | [data/SOURCES.md](data/SOURCES.md) |
| The readings | [data/readings](data/readings) |
| The proofs | [GitaLean](GitaLean) |
| The checks CI runs | [tools/ci.sh](tools/ci.sh) |
| The site | [docs](docs), served by GitHub Pages |

The shared parts come from [scripture-in-lean-template](https://github.com/Solarity-AI/scripture-in-lean-template).

## License

Free to download and use, personally or inside your organization, under the [Solarity AI Use License](LICENSE). Selling, redistributing or publishing modified versions needs written permission from Solarity AI LLC.

The pinned texts keep their own terms, listed in [data/SOURCES.md](data/SOURCES.md).

---
Made by [Solarity AI](https://solarityai.com) · Always Better.
© 2026 Solarity AI LLC. Solarity AI™ and the Solarity AI logo are trademarks of Solarity AI LLC. Free to use under the [Solarity AI Use License](LICENSE); see [TRADEMARKS.md](TRADEMARKS.md).
