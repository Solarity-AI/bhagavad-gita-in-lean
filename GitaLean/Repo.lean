/-
  SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com>
  SPDX-License-Identifier: LicenseRef-Solarity-AI-Use
-/
import GitaLean.generated.Topics
import GitaLean.Meter
import GitaLean.Speakers
import GitaLean.Qualities
/-! Everything the site shows. The numbers in the tables are computed by the code the theorems are about. -/
namespace GitaLean
open Scripture

/-- Why a verse is listed as an exception: about this edition's letters, never a judgment of the text. -/
def note : Nat × Nat → String
  | (2, 6) => "2 more syllables in the 1st half: a longer line, the same in the critical edition"
  | (2, 29) => "1 more syllable in the 1st half: a longer line, the same in the critical edition"
  | (5, 8) => "A slip of this copy: 1 more syllable in the 2nd half (श्रृणवन्, in the critical edition शृण्वन्)"
  | (8, 10) => "1 more syllable in the 2nd half: a longer line, the same in the critical edition"
  | (11, 1) => "1 more syllable in the 1st half: a longer line, the same in the critical edition"
  | (15, 3) => "1 more syllable in the 1st half: a longer line, the same in the critical edition"
  | (17, 23) => "A slip of this copy: the opening syllable Om is missing, which the critical edition prints"
  | (17, 25) => "A slip of this copy: the last syllable is missing (मोक्षकाङ्क्षि, in the critical edition मोक्षकाङ्क्षिभिः)"
  | _ => ""

def meterTable : Table where
  id := "meter"
  title := "The meter of all 701 verses"
  note := "Counted by Lean from the Devanagari letters, without the speakers' lines."
  columns := ["Meter", "Syllables", "Verses"]
  rows := let c := census verses
    [["Shloka (anushtubh)", "16 + 16 = 32", toString c.shloka],
     ["Trishtubh", "22 + 22 = 44", toString c.trishtubh],
     ["Neither exactly: the named exceptions", "listed below", toString c.others.length],
     ["All", "", toString verses.length]]

def exceptionTable : Table where
  id := "exceptions"
  title := "The 8 verses outside both counts"
  note := "5 are longer lines of the text itself, 3 are slips of this copy. The pinned text is shown as it is; nothing is corrected."
  columns := ["Verse", "Syllables in the 2 halves", "What differs"]
  rows := (census verses).others.map fun (c, n, s) =>
    [s!"{c}:{n}", " + ".intercalate (s.map toString), note (c, n)]

def speakerTable : Table where
  id := "speakers"
  title := "Who speaks"
  note := "A verse belongs to the latest speaker named. The often quoted count of 700 verses is shown beside it. 2 things differ. This edition also prints the opening question of chapter 13 (Arjuna). And in 1:21 and 1:28 it prints Arjuna's line at the head of the verse, where other editions print it in the middle, after half a verse of Sanjaya: with those 2 halves given to Sanjaya and 13:1 left out, the count is 84 and 41."
  columns := ["Speaker", "Verses in this edition", "Often quoted count"]
  rows := [["Krishna", toString speakers.krishna, "574"], ["Arjuna", toString speakers.arjuna, "84"],
    ["Sanjaya", toString speakers.sanjaya, "41"], ["Dhritarashtra", toString speakers.dhritarashtra, "1"],
    ["All", toString speakers.total, "700"]]

def qualitiesTable : Table where
  id := "qualities"
  title := "13 subjects sorted by the 3 qualities"
  note := "Each verse names its own quality and neither of the other 2, checked letter by letter. These are the subjects that get 1 verse for each quality; others are sorted inside 1 or 2 verses and are not in the table: faith and worship (17:2-4), 14:9 and 14:14-18."
  columns := ["Subject", "Sattva", "Rajas", "Tamas"]
  rows := qualityTable.map fun r =>
    [r.subject, s!"{r.chapter}:{r.sattva}", s!"{r.chapter}:{r.rajas}", s!"{r.chapter}:{r.tamas}"]

def repo : Repo :=
  { canon, texts, schools, topics
    tables := [meterTable, exceptionTable, speakerTable, qualitiesTable] }

end GitaLean
