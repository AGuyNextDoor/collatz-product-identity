/-
Block 65 : n ∈ [64·10⁶+1, 65·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_65_verified :
    ∀ n ∈ Finset.range 65000001, n ≥ 64000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
