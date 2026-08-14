/-
Block 35 : n ∈ [34·10⁶+1, 35·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_35_verified :
    ∀ n ∈ Finset.range 35000001, n ≥ 34000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
