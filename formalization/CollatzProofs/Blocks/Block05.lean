/-
Block 05 : n ∈ [4·10⁶ + 1, 5·10⁶].
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_05_verified :
    ∀ n ∈ Finset.range 5000001, n ≥ 4000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
