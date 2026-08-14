/-
Block 47 : n ∈ [46·10⁶+1, 47·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_47_verified :
    ∀ n ∈ Finset.range 47000001, n ≥ 46000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
