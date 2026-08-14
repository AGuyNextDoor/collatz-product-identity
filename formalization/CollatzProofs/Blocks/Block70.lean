/-
Block 70 : n ∈ [69·10⁶+1, 70·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_70_verified :
    ∀ n ∈ Finset.range 70000001, n ≥ 69000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
