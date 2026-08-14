/-
Block 92 : n ∈ [91·10⁶+1, 92·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_92_verified :
    ∀ n ∈ Finset.range 92000001, n ≥ 91000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
