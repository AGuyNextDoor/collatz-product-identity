/-
Block 08 : n ∈ [7·10⁶ + 1, 8·10⁶].
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_08_verified :
    ∀ n ∈ Finset.range 8000001, n ≥ 7000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
