/-
Block 71 : n ∈ [70·10⁶+1, 71·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_71_verified :
    ∀ n ∈ Finset.range 71000001, n ≥ 70000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
