/-
Block 38 : n ∈ [37·10⁶+1, 38·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_38_verified :
    ∀ n ∈ Finset.range 38000001, n ≥ 37000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
