/-
Block 95 : n ∈ [94·10⁶+1, 95·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_95_verified :
    ∀ n ∈ Finset.range 95000001, n ≥ 94000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
