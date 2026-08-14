/-
Block 07 : n ∈ [6·10⁶ + 1, 7·10⁶].
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_07_verified :
    ∀ n ∈ Finset.range 7000001, n ≥ 6000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
