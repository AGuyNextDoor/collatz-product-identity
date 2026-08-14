/-
Block 68 : n ∈ [67·10⁶+1, 68·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_68_verified :
    ∀ n ∈ Finset.range 68000001, n ≥ 67000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
