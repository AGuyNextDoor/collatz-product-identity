/-
Block 44 : n ∈ [43·10⁶+1, 44·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_44_verified :
    ∀ n ∈ Finset.range 44000001, n ≥ 43000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
