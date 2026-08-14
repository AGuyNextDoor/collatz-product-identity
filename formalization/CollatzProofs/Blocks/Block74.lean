/-
Block 74 : n ∈ [73·10⁶+1, 74·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_74_verified :
    ∀ n ∈ Finset.range 74000001, n ≥ 73000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
