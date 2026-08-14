/-
Block 18 : n ∈ [17·10⁶+1, 18·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_18_verified :
    ∀ n ∈ Finset.range 18000001, n ≥ 17000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
