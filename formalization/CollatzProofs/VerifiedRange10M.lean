/-
Push Lean machine-verification to n ≤ 10,000,000.
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 20000000 in
/-- All n in [1, 10,000,000] reach 1 in ≤ 2000 steps. Machine-verified. -/
theorem collatz_verified_10M :
    ∀ n ∈ Finset.range 10000001, n ≥ 1 → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
