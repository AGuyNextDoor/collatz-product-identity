/-
Block 27 : n ∈ [26·10⁶+1, 27·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_27_verified :
    ∀ n ∈ Finset.range 27000001, n ≥ 26000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
