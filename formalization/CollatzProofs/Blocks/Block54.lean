/-
Block 54 : n ∈ [53·10⁶+1, 54·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_54_verified :
    ∀ n ∈ Finset.range 54000001, n ≥ 53000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
