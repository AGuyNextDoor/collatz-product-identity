/-
Block 89 : n ∈ [88·10⁶+1, 89·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_89_verified :
    ∀ n ∈ Finset.range 89000001, n ≥ 88000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
