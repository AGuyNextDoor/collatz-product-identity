/-
Block 17 : n ∈ [16·10⁶+1, 17·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_17_verified :
    ∀ n ∈ Finset.range 17000001, n ≥ 16000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
