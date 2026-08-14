/-
Block 16 : n ∈ [15·10⁶+1, 16·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_16_verified :
    ∀ n ∈ Finset.range 16000001, n ≥ 15000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
