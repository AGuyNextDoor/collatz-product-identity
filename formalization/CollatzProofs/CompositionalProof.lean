/-
Option C : Compositional proof combining VerifiedRange + Block01-04.

Result: ∀ n ∈ [1, 4,000,000], n ≥ 1 → reachesOneIn n 2000 = true.

This is the composition of:
- VerifiedRange.collatz_verified_1000 (n ≤ 1000)
- VerifiedRange1M.collatz_verified_1M (n ≤ 10⁶)
- Block01-04 (n in [10⁶, 4·10⁶])
-/
import CollatzProofs.VerifiedRange1M
import CollatzProofs.Blocks.Block02
import CollatzProofs.Blocks.Block03
import CollatzProofs.Blocks.Block04
import Mathlib.Tactic

namespace Collatz

/-- Composition: Collatz for [1, 4·10⁶]. -/
theorem collatz_verified_4M :
    ∀ n ∈ Finset.range 4000001, n ≥ 1 → reachesOneIn n 2000 = true := by
  intro n hn hn_pos
  rcases Nat.lt_or_ge n 1000001 with h | h
  · -- n ≤ 10⁶
    exact collatz_verified_1M n (Finset.mem_range.mpr h) hn_pos
  rcases Nat.lt_or_ge n 2000001 with h2 | h2
  · -- 10⁶ < n ≤ 2·10⁶
    exact block_02_verified n (Finset.mem_range.mpr h2) h
  rcases Nat.lt_or_ge n 3000001 with h3 | h3
  · -- 2·10⁶ < n ≤ 3·10⁶
    exact block_03_verified n (Finset.mem_range.mpr h3) h2
  · -- 3·10⁶ < n ≤ 4·10⁶
    have hn4 : n < 4000001 := Finset.mem_range.mp hn
    exact block_04_verified n (Finset.mem_range.mpr hn4) h3

end Collatz
