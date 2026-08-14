/-
Block 86 : n ∈ [85·10⁶+1, 86·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_86_verified :
    ∀ n ∈ Finset.range 86000001, n ≥ 85000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
