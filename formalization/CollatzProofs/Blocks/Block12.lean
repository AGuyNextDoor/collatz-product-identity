/-
Block 12 : n ∈ [11·10⁶+1, 12·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_12_verified :
    ∀ n ∈ Finset.range 12000001, n ≥ 11000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
