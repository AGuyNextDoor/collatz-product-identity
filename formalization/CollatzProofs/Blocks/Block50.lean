/-
Block 50 : n ∈ [49·10⁶+1, 50·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_50_verified :
    ∀ n ∈ Finset.range 50000001, n ≥ 49000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
