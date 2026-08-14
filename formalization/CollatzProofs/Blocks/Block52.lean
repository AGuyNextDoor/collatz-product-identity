/-
Block 52 : n ∈ [51·10⁶+1, 52·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_52_verified :
    ∀ n ∈ Finset.range 52000001, n ≥ 51000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
