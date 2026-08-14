/-
Block 13 : n ∈ [12·10⁶+1, 13·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_13_verified :
    ∀ n ∈ Finset.range 13000001, n ≥ 12000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
