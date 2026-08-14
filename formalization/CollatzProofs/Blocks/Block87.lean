/-
Block 87 : n ∈ [86·10⁶+1, 87·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_87_verified :
    ∀ n ∈ Finset.range 87000001, n ≥ 86000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
