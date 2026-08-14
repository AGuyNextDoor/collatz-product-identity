/-
Block 81 : n ∈ [80·10⁶+1, 81·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_81_verified :
    ∀ n ∈ Finset.range 81000001, n ≥ 80000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
