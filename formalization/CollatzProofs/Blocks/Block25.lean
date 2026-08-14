/-
Block 25 : n ∈ [24·10⁶+1, 25·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_25_verified :
    ∀ n ∈ Finset.range 25000001, n ≥ 24000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
