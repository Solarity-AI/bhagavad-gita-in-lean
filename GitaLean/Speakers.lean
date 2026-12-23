/-
  SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com>
  SPDX-License-Identifier: LicenseRef-Solarity-AI-Use
-/
import GitaLean.Letters
/-!
  Who speaks each verse. A verse belongs to the speaker named by the latest
  speaker's line, as this edition prints them.

  In 1:21 and 1:28 this copy prints "Arjuna said" at the head of the verse. Other
  editions print it in the middle, after half a verse of Sanjaya. Here both verses
  count for Arjuna.
-/
namespace GitaLean
open Scripture

structure Tally where
  dhritarashtra : Nat := 0
  sanjaya       : Nat := 0
  arjuna        : Nat := 0
  krishna       : Nat := 0
  /-- Verses before any speaker is named. -/
  unnamed       : Nat := 0
  deriving DecidableEq, Repr

def Tally.add (t : Tally) : Option Speaker → Tally
  | some .dhritarashtra => { t with dhritarashtra := t.dhritarashtra + 1 }
  | some .sanjaya => { t with sanjaya := t.sanjaya + 1 }
  | some .arjuna => { t with arjuna := t.arjuna + 1 }
  | some .krishna => { t with krishna := t.krishna + 1 }
  | none => { t with unnamed := t.unnamed + 1 }

def Tally.total (t : Tally) : Nat := t.dhritarashtra + t.sanjaya + t.arjuna + t.krishna + t.unnamed

def tally : Option Speaker → Tally → List Verse → Tally
  | _, t, [] => t
  | current, t, v :: rest =>
    let now := (split v.letters).1 <|> current
    tally now (t.add now) rest

def speakers : Tally := tally none {} verses

set_option maxRecDepth 100000 in
/-- Krishna speaks 574 verses, Arjuna 86, Sanjaya 40 and Dhritarashtra 1. -/
theorem speaker_counts : speakers = ⟨1, 40, 86, 574, 0⟩ := by decide +kernel

theorem Tally.total_add (t : Tally) (s : Option Speaker) : (t.add s).total = t.total + 1 := by
  cases s with
  | none => simp only [Tally.add, Tally.total]; omega
  | some s => cases s <;> simp only [Tally.add, Tally.total] <;> omega

theorem tally_total (current : Option Speaker) (t : Tally) (vs : List Verse) :
    (tally current t vs).total = t.total + vs.length := by
  induction vs generalizing current t with
  | nil => rfl
  | cons v rest ih => simp only [tally, ih, Tally.total_add, List.length_cons]; omega

/-- The speakers' counts add up to the whole text: each verse is counted 1 time. -/
theorem speakers_add_up : speakers.total = verses.length := by
  simp only [speakers, tally_total]; simp [Tally.total]

end GitaLean
