/-
Block 36 : n ∈ [35·10⁶+1, 36·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_36_verified :
    ∀ n ∈ Finset.range 36000001, n ≥ 35000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
