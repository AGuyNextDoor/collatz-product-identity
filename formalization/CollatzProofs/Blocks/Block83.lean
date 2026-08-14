/-
Block 83 : n ∈ [82·10⁶+1, 83·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_83_verified :
    ∀ n ∈ Finset.range 83000001, n ≥ 82000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
