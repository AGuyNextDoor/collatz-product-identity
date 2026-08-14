/-
Block 67 : n ∈ [66·10⁶+1, 67·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_67_verified :
    ∀ n ∈ Finset.range 67000001, n ≥ 66000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
