/-
Block 34 : n ∈ [33·10⁶+1, 34·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_34_verified :
    ∀ n ∈ Finset.range 34000001, n ≥ 33000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
