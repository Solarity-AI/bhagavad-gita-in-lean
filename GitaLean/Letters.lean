/-
  SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com>
  SPDX-License-Identifier: LicenseRef-Solarity-AI-Use
-/
import GitaLean.generated.Texts
/-!
  Reading the Devanagari letters of the pinned text by their Unicode numbers.

  Every verse of this edition opens with the speaker's line when the speaker
  changes ("Arjuna said"). That line is prose, outside the meter.
-/
namespace GitaLean
open Scripture

/-- The verse opens with these letters: what follows them. -/
def after? : Codes → Codes → Option Codes
  | [], v => some v
  | _, [] => none
  | a :: p, b :: v => bif Nat.beq a b then after? p v else none

/-- The letters appear in the verse as 1 unbroken run. -/
def Has (word : Codes) : Codes → Bool
  | [] => word.isEmpty
  | c :: v => (after? word (c :: v)).isSome || Has word v

inductive Speaker | dhritarashtra | sanjaya | arjuna | krishna
  deriving DecidableEq, Repr, Inhabited

def Speaker.name : Speaker → String
  | .dhritarashtra => "Dhritarashtra" | .sanjaya => "Sanjaya"
  | .arjuna => "Arjuna" | .krishna => "Krishna"

/-- The speakers' lines as this edition writes them (Sanjaya's name in 2 spellings). -/
def speakerLines : List (Speaker × Codes) := [
  (.dhritarashtra, [0x927, 0x943, 0x924, 0x930, 0x93e, 0x937, 0x94d, 0x91f, 0x94d, 0x930, 0x20,
    0x909, 0x935, 0x93e, 0x91a]) /- धृतराष्ट्र उवाच -/,
  (.sanjaya, [0x938, 0x91e, 0x94d, 0x91c, 0x92f, 0x20, 0x909, 0x935, 0x93e, 0x91a]) /- सञ्जय उवाच -/,
  (.sanjaya, [0x938, 0x902, 0x91c, 0x92f, 0x20, 0x909, 0x935, 0x93e, 0x91a]) /- संजय उवाच -/,
  (.arjuna, [0x905, 0x930, 0x94d, 0x91c, 0x941, 0x928, 0x20, 0x909, 0x935, 0x93e, 0x91a]) /- अर्जुन उवाच -/,
  (.krishna, [0x936, 0x94d, 0x930, 0x940, 0x20, 0x92d, 0x917, 0x935, 0x93e, 0x928, 0x941, 0x935, 0x93e,
    0x91a]) /- श्री भगवानुवाच -/]

def speakerIn (v : Codes) : List (Speaker × Codes) → Option Speaker × Codes
  | [] => (none, v)
  | (s, line) :: rest => match after? line v with
    | some body => (some s, body)
    | none => speakerIn v rest

/-- The speaker named at the head of the verse, if any, and the verse without that line. -/
def split (v : Codes) : Option Speaker × Codes := speakerIn v speakerLines

/-- 1 verse with its chapter and its number. -/
structure Verse where
  chapter : Nat
  number  : Nat
  letters : Codes

def numberFrom (chapter : Nat) : Nat → List Codes → List Verse
  | _, [] => []
  | n, v :: vs => ⟨chapter, n, v⟩ :: numberFrom chapter (n + 1) vs

def chaptersFrom : Nat → List (Nat × List Codes) → List Verse
  | _, [] => []
  | c, (start, vs) :: rest => numberFrom c start vs ++ chaptersFrom (c + 1) rest

/-- Every verse of the pinned Sanskrit text, in order. -/
def verses : List Verse := (textSanskritCodes.map (chaptersFrom 1)).flatten

def letters? (chapter number : Nat) : Option Codes :=
  (verses.find? fun v => Nat.beq v.chapter chapter && Nat.beq v.number number).map (·.letters)

set_option maxRecDepth 100000 in
theorem verses_count : verses.length = 701 := by decide +kernel

/-- The letters hold 1 book of 18 chapters, and 701 verses in all. -/
theorem chapters_and_verses : textSanskritCodes.map List.length = [18] ∧ verses.length = 701 :=
  ⟨by decide +kernel, verses_count⟩

end GitaLean
