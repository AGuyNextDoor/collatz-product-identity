/-
Block 09 : n ∈ [8·10⁶ + 1, 9·10⁶].
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_09_verified :
    ∀ n ∈ Finset.range 9000001, n ≥ 8000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
