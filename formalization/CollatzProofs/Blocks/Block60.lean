/-
Block 60 : n ∈ [59·10⁶+1, 60·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_60_verified :
    ∀ n ∈ Finset.range 60000001, n ≥ 59000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
