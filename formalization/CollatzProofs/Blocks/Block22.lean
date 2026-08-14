/-
Block 22 : n ∈ [21·10⁶+1, 22·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_22_verified :
    ∀ n ∈ Finset.range 22000001, n ≥ 21000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
