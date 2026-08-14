/-
Block 48 : n ∈ [47·10⁶+1, 48·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_48_verified :
    ∀ n ∈ Finset.range 48000001, n ≥ 47000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
