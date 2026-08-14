/-
Block 76 : n ∈ [75·10⁶+1, 76·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_76_verified :
    ∀ n ∈ Finset.range 76000001, n ≥ 75000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
