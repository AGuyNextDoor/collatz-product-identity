/-
Block 88 : n ∈ [87·10⁶+1, 88·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_88_verified :
    ∀ n ∈ Finset.range 88000001, n ≥ 87000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
