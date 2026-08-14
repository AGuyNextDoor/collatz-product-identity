/-
Block 04 : n ∈ [3·10⁶ + 1, 4·10⁶].
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_04_verified :
    ∀ n ∈ Finset.range 4000001, n ≥ 3000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
