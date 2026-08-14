/-
Block 73 : n ∈ [72·10⁶+1, 73·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_73_verified :
    ∀ n ∈ Finset.range 73000001, n ≥ 72000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
