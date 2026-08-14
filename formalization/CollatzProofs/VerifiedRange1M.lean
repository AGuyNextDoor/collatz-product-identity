/-
Push Lean machine-verification to n ≤ 1,000,000.
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
/-- All n in [1, 1,000,000] reach 1 in ≤ 2000 steps. Machine-verified by native_decide. -/
theorem collatz_verified_1M :
    ∀ n ∈ Finset.range 1000001, n ≥ 1 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
