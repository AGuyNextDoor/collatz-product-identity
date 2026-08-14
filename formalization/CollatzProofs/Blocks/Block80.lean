/-
Block 80 : n ∈ [79·10⁶+1, 80·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_80_verified :
    ∀ n ∈ Finset.range 80000001, n ≥ 79000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
