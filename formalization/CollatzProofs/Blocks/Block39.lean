/-
Block 39 : n ∈ [38·10⁶+1, 39·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_39_verified :
    ∀ n ∈ Finset.range 39000001, n ≥ 38000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
