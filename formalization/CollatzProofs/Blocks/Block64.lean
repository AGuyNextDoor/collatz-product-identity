/-
Block 64 : n ∈ [63·10⁶+1, 64·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_64_verified :
    ∀ n ∈ Finset.range 64000001, n ≥ 63000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
