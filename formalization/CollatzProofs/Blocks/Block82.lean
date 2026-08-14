/-
Block 82 : n ∈ [81·10⁶+1, 82·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_82_verified :
    ∀ n ∈ Finset.range 82000001, n ≥ 81000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
