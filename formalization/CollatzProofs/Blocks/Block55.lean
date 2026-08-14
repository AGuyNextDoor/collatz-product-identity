/-
Block 55 : n ∈ [54·10⁶+1, 55·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_55_verified :
    ∀ n ∈ Finset.range 55000001, n ≥ 54000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
