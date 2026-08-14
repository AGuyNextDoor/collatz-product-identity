/-
Block 26 : n ∈ [25·10⁶+1, 26·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_26_verified :
    ∀ n ∈ Finset.range 26000001, n ≥ 25000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
