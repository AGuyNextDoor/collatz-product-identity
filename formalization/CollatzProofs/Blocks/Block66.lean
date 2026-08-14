/-
Block 66 : n ∈ [65·10⁶+1, 66·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_66_verified :
    ∀ n ∈ Finset.range 66000001, n ≥ 65000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
