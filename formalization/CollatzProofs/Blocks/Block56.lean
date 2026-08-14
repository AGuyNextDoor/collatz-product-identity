/-
Block 56 : n ∈ [55·10⁶+1, 56·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_56_verified :
    ∀ n ∈ Finset.range 56000001, n ≥ 55000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
