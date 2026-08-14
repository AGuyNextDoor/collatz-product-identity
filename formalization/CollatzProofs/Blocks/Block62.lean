/-
Block 62 : n ∈ [61·10⁶+1, 62·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_62_verified :
    ∀ n ∈ Finset.range 62000001, n ≥ 61000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
