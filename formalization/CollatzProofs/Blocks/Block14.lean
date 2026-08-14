/-
Block 14 : n ∈ [13·10⁶+1, 14·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_14_verified :
    ∀ n ∈ Finset.range 14000001, n ≥ 13000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
