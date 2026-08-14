/-
Block 57 : n ∈ [56·10⁶+1, 57·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_57_verified :
    ∀ n ∈ Finset.range 57000001, n ≥ 56000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
