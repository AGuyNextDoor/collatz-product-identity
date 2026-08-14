/-
Block 93 : n ∈ [92·10⁶+1, 93·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_93_verified :
    ∀ n ∈ Finset.range 93000001, n ≥ 92000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
