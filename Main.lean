/-
  SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com>
  SPDX-License-Identifier: LicenseRef-Solarity-AI-Use
-/
import Scripture
import GitaLean

def main (args : List String) : IO UInt32 := Scripture.Cli.run GitaLean.repo args
