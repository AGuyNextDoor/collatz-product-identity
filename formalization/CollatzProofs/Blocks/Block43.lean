/-
Block 43 : n ∈ [42·10⁶+1, 43·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_43_verified :
    ∀ n ∈ Finset.range 43000001, n ≥ 42000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
