/-
Block 75 : n ∈ [74·10⁶+1, 75·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_75_verified :
    ∀ n ∈ Finset.range 75000001, n ≥ 74000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
