/-
  SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com>
  SPDX-License-Identifier: LicenseRef-Solarity-AI-Use
-/
import GitaLean.Letters
/-!
  The 3 qualities (gunas): sattva (clarity), rajas (passion) and tamas (darkness).
  The table holds the 13 subjects of chapters 14, 17 and 18 that get 1 verse for
  each quality. It is typed by hand. Subjects sorted inside 1 or 2 verses are not in
  it: faith and worship (17:2-4), 14:9 and 14:14-18.

  Lean checks the table against the letters: each verse names its own quality and
  neither of the other 2.
-/
namespace GitaLean
open Scripture

inductive Quality | sattva | rajas | tamas
  deriving DecidableEq, Repr, Inhabited

def Quality.name : Quality → String
  | .sattva => "Sattva" | .rajas => "Rajas" | .tamas => "Tamas"

/-- The word stems that name a quality in the text. -/
def Quality.stems : Quality → List Codes
  | .sattva => [[0x938, 0x924, 0x94d, 0x924, 0x94d, 0x935] /- सत्त्व -/,
      [0x938, 0x93e, 0x924, 0x94d, 0x924, 0x94d, 0x935] /- सात्त्व -/]
  | .rajas => [[0x930, 0x93e, 0x91c, 0x938] /- राजस -/, [0x930, 0x91c, 0x938] /- रजस -/,
      [0x930, 0x91c, 0x94b] /- रजो -/, [0x930, 0x91c, 0x903] /- रजः -/, [0x930, 0x91c, 0x936] /- रजश -/]
  | .tamas => [[0x924, 0x93e, 0x92e, 0x938] /- तामस -/, [0x924, 0x92e, 0x938] /- तमस -/,
      [0x924, 0x92e, 0x94b] /- तमो -/, [0x924, 0x92e, 0x903] /- तमः -/, [0x924, 0x92e, 0x936] /- तमश -/,
      [0x930, 0x91c, 0x938, 0x94d, 0x924, 0x92e] /- रजस्तम -/]

def names (q : Quality) (v : Codes) : Bool := q.stems.any (Has · v)

/-- 1 subject with the verse numbers of its 3 kinds. -/
structure Row where
  subject : String
  chapter : Nat
  sattva  : Nat
  rajas   : Nat
  tamas   : Nat
  deriving Repr

def qualityTable : List Row := [
  ⟨"What the quality is", 14, 6, 7, 8⟩,
  ⟨"The sign that it prevails", 14, 11, 12, 13⟩,
  ⟨"Food", 17, 8, 9, 10⟩,
  ⟨"Sacrifice", 17, 11, 12, 13⟩,
  ⟨"Austerity", 17, 17, 18, 19⟩,
  ⟨"Gift", 17, 20, 21, 22⟩,
  ⟨"Renunciation", 18, 9, 8, 7⟩,
  ⟨"Knowledge", 18, 20, 21, 22⟩,
  ⟨"Action", 18, 23, 24, 25⟩,
  ⟨"The doer", 18, 26, 27, 28⟩,
  ⟨"Understanding", 18, 30, 31, 32⟩,
  ⟨"Firmness", 18, 33, 34, 35⟩,
  ⟨"Happiness", 18, 37, 38, 39⟩]

/-- The verse exists, names `q`, and names neither of the other 2 qualities. -/
def onlyNames (q : Quality) (chapter number : Nat) : Bool :=
  match letters? chapter number with
  | some v => [Quality.sattva, .rajas, .tamas].all fun p => names p v == (p == q)
  | none => false

def Row.ok (r : Row) : Bool :=
  onlyNames .sattva r.chapter r.sattva && onlyNames .rajas r.chapter r.rajas &&
  onlyNames .tamas r.chapter r.tamas

set_option maxRecDepth 100000 in
/-- All 39 cells (13 subjects, 3 qualities) are filled by a verse that names exactly its own quality. -/
theorem quality_table_filled : qualityTable.all Row.ok = true := by decide +kernel

theorem quality_cells : qualityTable.length * 3 = 39 := by decide

def Row.holds (r : Row) (chapter number : Nat) : Bool :=
  Nat.beq r.chapter chapter && [r.sattva, r.rajas, r.tamas].any (Nat.beq number)

/-- 10 verses that name all 3 qualities at once. -/
def allThree : List (Nat × Nat) :=
  [(7, 12), (14, 5), (14, 9), (14, 10), (14, 16), (14, 17), (14, 18), (17, 1), (17, 2), (17, 4)]

def namesAll (chapter number : Nat) : Bool :=
  match letters? chapter number with
  | some v => [Quality.sattva, .rajas, .tamas].all (names · v)
  | none => false

set_option maxRecDepth 100000 in
/-- Each of the 10 verses names all 3 qualities, and none of them is in the table. -/
theorem outside_the_table :
    (allThree.all fun v => namesAll v.1 v.2 && !qualityTable.any (·.holds v.1 v.2)) = true := by decide +kernel

end GitaLean
