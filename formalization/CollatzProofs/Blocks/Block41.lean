/-
Block 41 : n ∈ [40·10⁶+1, 41·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_41_verified :
    ∀ n ∈ Finset.range 41000001, n ≥ 40000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
