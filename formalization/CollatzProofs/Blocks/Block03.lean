/-
Block 03 : n ∈ [2·10⁶ + 1, 3·10⁶].
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_03_verified :
    ∀ n ∈ Finset.range 3000001, n ≥ 2000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
