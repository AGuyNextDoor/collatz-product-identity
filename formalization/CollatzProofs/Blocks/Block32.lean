/-
Block 32 : n ∈ [31·10⁶+1, 32·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_32_verified :
    ∀ n ∈ Finset.range 32000001, n ≥ 31000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
