/-
Block 28 : n ∈ [27·10⁶+1, 28·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_28_verified :
    ∀ n ∈ Finset.range 28000001, n ≥ 27000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
