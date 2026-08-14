/-
Block 02 : n ∈ [10⁶ + 1, 2·10⁶].
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
/-- Block 02 : all n in [10⁶, 2·10⁶] reach 1. -/
theorem block_02_verified :
    ∀ n ∈ Finset.range 2000001, n ≥ 1000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
