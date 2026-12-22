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
  | (2, 6) => "2 more syllables in the 1st half: a longer line, printed so in the usual editions"
  | (2, 29) => "1 more syllable in the 1st half: a longer line, printed so in the usual editions"
  | (5, 8) => "This edition spells a word of the 2nd half with 1 more syllable (श्रृणवन् for शृण्वन्)"
  | (8, 10) => "1 more syllable in the 2nd half: a longer line, printed so in the usual editions"
  | (11, 1) => "1 more syllable in the 1st half: a longer line, printed so in the usual editions"
  | (15, 3) => "1 more syllable in the 1st half: a longer line, printed so in the usual editions"
  | (17, 23) => "This edition leaves out the opening syllable Om, which the usual editions print"
  | (17, 25) => "This edition leaves out the last syllable (मोक्षकाङ्क्षि for मोक्षकाङ्क्षिभिः)"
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
  note := "The pinned text is shown as it is; nothing is corrected."
  columns := ["Verse", "Syllables in the 2 halves", "What differs"]
  rows := (census verses).others.map fun (c, n, s) =>
    [s!"{c}:{n}", " + ".intercalate (s.map toString), note (c, n)]

def speakerTable : Table where
  id := "speakers"
  title := "Who speaks"
  note := "A verse belongs to the latest speaker named. The often quoted count of 700 verses is shown beside it: this edition also prints the opening question of chapter 13 (Arjuna), and gives Arjuna 1 verse that the other count gives Sanjaya."
  columns := ["Speaker", "Verses in this edition", "Often quoted count"]
  rows := [["Krishna", toString speakers.krishna, "574"], ["Arjuna", toString speakers.arjuna, "84"],
    ["Sanjaya", toString speakers.sanjaya, "41"], ["Dhritarashtra", toString speakers.dhritarashtra, "1"],
    ["All", toString speakers.total, "700"]]

def qualitiesTable : Table where
  id := "qualities"
  title := "13 subjects sorted by the 3 qualities"
  note := "Each verse names its own quality and neither of the other 2, checked letter by letter."
  columns := ["Subject", "Sattva", "Rajas", "Tamas"]
  rows := qualityTable.map fun r =>
    [r.subject, s!"{r.chapter}:{r.sattva}", s!"{r.chapter}:{r.rajas}", s!"{r.chapter}:{r.tamas}"]

def repo : Repo :=
  { canon, texts, schools, topics
    tables := [meterTable, exceptionTable, speakerTable, qualitiesTable] }

end GitaLean
