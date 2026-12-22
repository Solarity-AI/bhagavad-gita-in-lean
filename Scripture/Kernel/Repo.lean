/-
  SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com>
  SPDX-License-Identifier: LicenseRef-Solarity-AI-Use
-/
import Scripture.Kernel.Tension
import Scripture.Kernel.Text
/-!
  Everything 1 repo shows, in 1 value: the site and the text dump are printed
  from it, so a page can only show what Lean has compiled.
-/
namespace Scripture

structure School where
  id   : String
  name : String
  deriving Repr, Inhabited

/-- A table of results computed in Lean, shown on the site. -/
structure Table where
  id      : String
  title   : String
  note    : String
  columns : List String
  rows    : List (List String)
  deriving Repr, Inhabited

structure Repo where
  canon   : Canon
  texts   : List Text
  schools : List School
  topics  : List Topic
  tables  : List Table
  deriving Inhabited

/-- The text has the canon's chapters, with the same opening verse and count in each. -/
def Text.matchesCanon (c : Canon) (t : Text) : Bool :=
  t.books.map (fun b => b.map fun ch => Chapter.mk ch.start ch.verses.length)
    == c.map (·.chapters)

/-- The verse at a reference, when the text shares the canon's numbers. -/
def Text.verse? (t : Text) (r : Ref) : Option String := do
  let b ← t.books[r.book]?
  let ch ← b[r.chapter - 1]?
  if t.aligned && r.chapter ≥ 1 && r.verse ≥ ch.start then ch.verses[r.verse - ch.start]? else none

end Scripture
