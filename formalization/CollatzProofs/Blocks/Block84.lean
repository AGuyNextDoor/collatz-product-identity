/-
Block 84 : n ∈ [83·10⁶+1, 84·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_84_verified :
    ∀ n ∈ Finset.range 84000001, n ≥ 83000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
