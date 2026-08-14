/-
Block 33 : n ∈ [32·10⁶+1, 33·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_33_verified :
    ∀ n ∈ Finset.range 33000001, n ≥ 32000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
