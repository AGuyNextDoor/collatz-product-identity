/-
Block 06 : n ∈ [5·10⁶ + 1, 6·10⁶].
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_06_verified :
    ∀ n ∈ Finset.range 6000001, n ≥ 5000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
