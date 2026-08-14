/-
Block 45 : n ∈ [44·10⁶+1, 45·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_45_verified :
    ∀ n ∈ Finset.range 45000001, n ≥ 44000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
