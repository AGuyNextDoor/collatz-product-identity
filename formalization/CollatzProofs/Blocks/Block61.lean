/-
Block 61 : n ∈ [60·10⁶+1, 61·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_61_verified :
    ∀ n ∈ Finset.range 61000001, n ≥ 60000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
