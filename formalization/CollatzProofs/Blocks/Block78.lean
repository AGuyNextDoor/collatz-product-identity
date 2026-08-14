/-
Block 78 : n ∈ [77·10⁶+1, 78·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_78_verified :
    ∀ n ∈ Finset.range 78000001, n ≥ 77000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
