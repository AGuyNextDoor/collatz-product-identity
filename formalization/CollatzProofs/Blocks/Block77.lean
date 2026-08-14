/-
Block 77 : n ∈ [76·10⁶+1, 77·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_77_verified :
    ∀ n ∈ Finset.range 77000001, n ≥ 76000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
