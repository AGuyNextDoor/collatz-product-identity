/-
Block 91 : n ∈ [90·10⁶+1, 91·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_91_verified :
    ∀ n ∈ Finset.range 91000001, n ≥ 90000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
