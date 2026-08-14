/-
Block 49 : n ∈ [48·10⁶+1, 49·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_49_verified :
    ∀ n ∈ Finset.range 49000001, n ≥ 48000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
