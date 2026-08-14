/-
Block 19 : n ∈ [18·10⁶+1, 19·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_19_verified :
    ∀ n ∈ Finset.range 19000001, n ≥ 18000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
