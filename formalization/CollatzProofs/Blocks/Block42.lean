/-
Block 42 : n ∈ [41·10⁶+1, 42·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_42_verified :
    ∀ n ∈ Finset.range 42000001, n ≥ 41000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
