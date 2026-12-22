#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com>
# SPDX-License-Identifier: LicenseRef-Solarity-AI-Use
"""Rebuild data/text/*.tsv from the published sources and compare with the pinned files.

  python3 data/fetch.py           # compare (needs the network)
  python3 data/fetch.py --write   # write the files, then run tools/pin.py --write
"""
import json
import re
import sys
import urllib.request
from pathlib import Path

TEXT = Path(__file__).resolve().parent / "text"
COMMIT = "c6fce39595445768876ddbb8d1268a9c935e1d2b"
SANSKRIT = f"https://raw.githubusercontent.com/gita/gita/{COMMIT}/data/verse.json"
ARNOLD = "https://www.gutenberg.org/cache/epub/2388/pg2388.txt"


def get(url: str) -> str:
    with urllib.request.urlopen(urllib.request.Request(url, headers={"User-Agent": "Mozilla/5.0"}), timeout=60) as r:
        return r.read().decode("utf-8-sig")


def sanskrit() -> str:
    """1 line per verse. The only change: a run of spaces and line breaks becomes 1 space."""
    rows = sorted(json.loads(get(SANSKRIT)), key=lambda v: (v["chapter_number"], v["verse_number"]))
    return "".join(f"gita {v['chapter_number']}:{v['verse_number']}\t{' '.join(v['text'].split())}\n" for v in rows)


def arnold() -> str:
    """1 line per printed line of the 18 chapters: spaces at both ends and empty lines are left
    out, and so are the preface, the contents and the notes after the poem."""
    out, chapter, line = [], 0, 0
    for row in get(ARNOLD).split("\n"):
        row = row.strip()
        if re.fullmatch(r"CHAPTER [IVX]+", row):
            chapter, line = chapter + 1, 0
        elif chapter and (row.startswith("[FN#1]") or row.startswith("*** END")):
            break
        if chapter and row:
            line += 1
            out.append(f"gita {chapter}:{line}\t{row}\n")
    assert chapter == 18, chapter
    return "".join(out)


def main() -> int:
    bad = 0
    for name, make in [("sanskrit", sanskrit), ("arnold-1885", arnold)]:
        p, text = TEXT / f"{name}.tsv", make()
        if "--write" in sys.argv:
            p.parent.mkdir(parents=True, exist_ok=True)
            p.write_text(text, encoding="utf-8")
        ok = p.read_text(encoding="utf-8") == text
        bad += not ok
        print("✅" if ok else "❌", f"{name}: {text.count(chr(10))} lines, {'as' if ok else 'NOT as'} in the source")
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
