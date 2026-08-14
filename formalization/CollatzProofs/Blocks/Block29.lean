/-
Block 29 : n ∈ [28·10⁶+1, 29·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_29_verified :
    ∀ n ∈ Finset.range 29000001, n ≥ 28000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
