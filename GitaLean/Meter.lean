/-
  SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com>
  SPDX-License-Identifier: LicenseRef-Solarity-AI-Use
-/
import GitaLean.Letters
/-!
  The meter, counted from the letters.

  In Devanagari a consonant carries the vowel "a" unless a vowel sign replaces it
  or a virama (the small stroke below) removes it. So the syllables of a line are
  its independent vowels and its consonants, less its viramas. Vowel signs, the
  dot of the nasal, the avagraha and the digits add none.

  A shloka (anushtubh) has 4 quarters of 8 syllables, 32 in all; a trishtubh has 4 of
  11, 44 in all. The danda (।) stands after each half, so a verse in meter has
  halves of 16 and 16, or of 22 and 22.
-/
namespace GitaLean
open Scripture

/-- Independent vowels are U+0905 to U+0914, consonants U+0915 to U+0939. -/
def isLetter (c : Nat) : Bool := Nat.ble 0x905 c && Nat.ble c 0x939

/-- The syllables before each danda. Pieces with no syllable (the verse number) are left out. -/
def halves : Nat → Codes → List Nat
  | n, [] => bif Nat.beq n 0 then [] else [n]
  | n, c :: v =>
    bif Nat.beq c 0x964 then (bif Nat.beq n 0 then halves 0 v else n :: halves 0 v)
    else bif isLetter c then halves (n + 1) v
    else bif Nat.beq c 0x94d then halves (n - 1) v
    else halves n v

/-- The halves of a verse, without the speaker's line. -/
def shape (v : Codes) : List Nat := halves 0 (split v).2

inductive Meter | shloka | trishtubh
  deriving DecidableEq, Repr

def meterOf : List Nat → Option Meter
  | [a, b] =>
    bif Nat.beq a 16 && Nat.beq b 16 then some .shloka
    else bif Nat.beq a 22 && Nat.beq b 22 then some .trishtubh else none
  | _ => none

/-- How many verses fit each meter, and every verse that fits neither with its 2 counts. -/
structure Census where
  shloka    : Nat
  trishtubh : Nat
  others    : List (Nat × Nat × List Nat)
  deriving DecidableEq, Repr

def census : List Verse → Census
  | [] => ⟨0, 0, []⟩
  | v :: rest =>
    let c := census rest
    let s := shape v.letters
    match meterOf s with
    | some .shloka => { c with shloka := c.shloka + 1 }
    | some .trishtubh => { c with trishtubh := c.trishtubh + 1 }
    | none => { c with others := (v.chapter, v.number, s) :: c.others }

/-- The 8 verses of this edition that fit neither meter exactly. -/
def exceptions : List (Nat × Nat × List Nat) := [
  (2, 6, [24, 22]), (2, 29, [23, 22]), (5, 8, [16, 17]), (8, 10, [22, 23]),
  (11, 1, [17, 16]), (15, 3, [23, 22]), (17, 23, [15, 16]), (17, 25, [16, 15])]

set_option maxRecDepth 100000 in
/-- 642 verses are shlokas, 51 are trishtubhs, and exactly 8 named verses are neither. -/
theorem meter_census : census verses = ⟨642, 51, exceptions⟩ := by decide +kernel

/-- Each verse is counted 1 time: in a meter or among the exceptions. -/
theorem census_total (vs : List Verse) :
    (census vs).shloka + (census vs).trishtubh + (census vs).others.length = vs.length := by
  induction vs with
  | nil => rfl
  | cons v rest ih =>
    simp only [census, List.length_cons]
    split <;> simp only [List.length_cons] <;> omega

/-- A verse outside the exception list is a shloka or a trishtubh. -/
theorem census_covers (vs : List Verse) (v : Verse) (h : v ∈ vs)
    (out : (v.chapter, v.number, shape v.letters) ∉ (census vs).others) :
    (meterOf (shape v.letters)).isSome := by
  induction vs with
  | nil => cases h
  | cons w rest ih =>
    simp only [census] at out
    rcases List.mem_cons.mp h with rfl | hr
    · split at out <;> simp_all
    · split at out
      · exact ih hr out
      · exact ih hr out
      · exact ih hr (fun m => out (List.mem_cons_of_mem _ m))

/-- Every verse of the pinned text is in 1 of the 2 meters, or is 1 of the 8 named exceptions. -/
theorem every_verse_in_meter (v : Verse) (h : v ∈ verses)
    (out : (v.chapter, v.number, shape v.letters) ∉ exceptions) :
    (meterOf (shape v.letters)).isSome := by
  apply census_covers verses v h
  rw [meter_census]
  exact out

end GitaLean
