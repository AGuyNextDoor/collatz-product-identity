/-
Block 24 : n ∈ [23·10⁶+1, 24·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_24_verified :
    ∀ n ∈ Finset.range 24000001, n ≥ 23000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
