/-
Compositional proof for [1, 10⁷].

Combines :
- collatz_verified_1M    : n ≤ 10⁶
- block_02_verified      : n ∈ [10⁶+1, 2·10⁶]
- block_03_verified      : n ∈ [2·10⁶+1, 3·10⁶]
- block_04_verified      : n ∈ [3·10⁶+1, 4·10⁶]
- block_05_verified      : n ∈ [4·10⁶+1, 5·10⁶]
- block_06_verified      : n ∈ [5·10⁶+1, 6·10⁶]
- block_07_verified      : n ∈ [6·10⁶+1, 7·10⁶]
- block_08_verified      : n ∈ [7·10⁶+1, 8·10⁶]
- block_09_verified      : n ∈ [8·10⁶+1, 9·10⁶]
- block_10_verified      : n ∈ [9·10⁶+1, 10⁷]

Result : ∀ n ∈ [1, 10⁷], Collatz holds (machine-verified Lean).
-/
import CollatzProofs.VerifiedRange1M
import CollatzProofs.Blocks.Block02
import CollatzProofs.Blocks.Block03
import CollatzProofs.Blocks.Block04
import CollatzProofs.Blocks.Block05
import CollatzProofs.Blocks.Block06
import CollatzProofs.Blocks.Block07
import CollatzProofs.Blocks.Block08
import CollatzProofs.Blocks.Block09
import CollatzProofs.Blocks.Block10
import Mathlib.Tactic

namespace Collatz

/-- Composition: Collatz for [1, 10⁷]. -/
theorem collatz_verified_10M :
    ∀ n ∈ Finset.range 10000001, n ≥ 1 → reachesOneIn n 2000 = true := by
  intro n hn hn_pos
  rcases Nat.lt_or_ge n 1000001 with h | h
  · exact collatz_verified_1M n (Finset.mem_range.mpr h) hn_pos
  rcases Nat.lt_or_ge n 2000001 with h2 | h2
  · exact block_02_verified n (Finset.mem_range.mpr h2) h
  rcases Nat.lt_or_ge n 3000001 with h3 | h3
  · exact block_03_verified n (Finset.mem_range.mpr h3) h2
  rcases Nat.lt_or_ge n 4000001 with h4 | h4
  · exact block_04_verified n (Finset.mem_range.mpr h4) h3
  rcases Nat.lt_or_ge n 5000001 with h5 | h5
  · exact block_05_verified n (Finset.mem_range.mpr h5) h4
  rcases Nat.lt_or_ge n 6000001 with h6 | h6
  · exact block_06_verified n (Finset.mem_range.mpr h6) h5
  rcases Nat.lt_or_ge n 7000001 with h7 | h7
  · exact block_07_verified n (Finset.mem_range.mpr h7) h6
  rcases Nat.lt_or_ge n 8000001 with h8 | h8
  · exact block_08_verified n (Finset.mem_range.mpr h8) h7
  rcases Nat.lt_or_ge n 9000001 with h9 | h9
  · exact block_09_verified n (Finset.mem_range.mpr h9) h8
  · have hn10 : n < 10000001 := Finset.mem_range.mp hn
    exact block_10_verified n (Finset.mem_range.mpr hn10) h9

end Collatz
