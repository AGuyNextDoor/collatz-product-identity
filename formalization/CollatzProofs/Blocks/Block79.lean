/-
Block 79 : n ∈ [78·10⁶+1, 79·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_79_verified :
    ∀ n ∈ Finset.range 79000001, n ≥ 78000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
