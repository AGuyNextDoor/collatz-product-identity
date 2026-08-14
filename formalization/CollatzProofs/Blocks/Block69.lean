/-
Block 69 : n ∈ [68·10⁶+1, 69·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_69_verified :
    ∀ n ∈ Finset.range 69000001, n ≥ 68000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
