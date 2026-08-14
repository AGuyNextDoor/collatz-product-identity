/-
Block 11 : n ∈ [10·10⁶+1, 11·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_11_verified :
    ∀ n ∈ Finset.range 11000001, n ≥ 10000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
