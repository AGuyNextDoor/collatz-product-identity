/-
Block 30 : n ∈ [29·10⁶+1, 30·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_30_verified :
    ∀ n ∈ Finset.range 30000001, n ≥ 29000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
