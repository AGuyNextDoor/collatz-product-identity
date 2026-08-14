/-
Block 10 : n ∈ [9·10⁶ + 1, 10⁷].
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_10_verified :
    ∀ n ∈ Finset.range 10000001, n ≥ 9000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
