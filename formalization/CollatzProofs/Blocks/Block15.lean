/-
Block 15 : n ∈ [14·10⁶+1, 15·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_15_verified :
    ∀ n ∈ Finset.range 15000001, n ≥ 14000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
