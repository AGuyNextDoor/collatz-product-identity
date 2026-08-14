/-
Block 85 : n ∈ [84·10⁶+1, 85·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_85_verified :
    ∀ n ∈ Finset.range 85000001, n ≥ 84000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
