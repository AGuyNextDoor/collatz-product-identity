/-
Block 72 : n ∈ [71·10⁶+1, 72·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_72_verified :
    ∀ n ∈ Finset.range 72000001, n ≥ 71000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
