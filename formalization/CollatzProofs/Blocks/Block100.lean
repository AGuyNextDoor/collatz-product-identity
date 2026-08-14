/-
Block 100 : n ∈ [99·10⁶+1, 100·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_100_verified :
    ∀ n ∈ Finset.range 100000001, n ≥ 99000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
