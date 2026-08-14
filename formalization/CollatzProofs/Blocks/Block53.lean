/-
Block 53 : n ∈ [52·10⁶+1, 53·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_53_verified :
    ∀ n ∈ Finset.range 53000001, n ≥ 52000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
