/-
Block 90 : n ∈ [89·10⁶+1, 90·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_90_verified :
    ∀ n ∈ Finset.range 90000001, n ≥ 89000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
