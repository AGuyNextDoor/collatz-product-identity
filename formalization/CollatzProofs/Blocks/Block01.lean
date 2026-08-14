/-
Block 01 : n ∈ [1, 1,000,000]. Same as VerifiedRange1M but as a block.
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_01_verified :
    ∀ n ∈ Finset.range 1000001, n ≥ 1 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
