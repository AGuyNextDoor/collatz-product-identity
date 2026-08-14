/-
Block 97 : n ∈ [96·10⁶+1, 97·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_97_verified :
    ∀ n ∈ Finset.range 97000001, n ≥ 96000001 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
