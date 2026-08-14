/-
Push Lean machine-verification to n ≤ 100000.
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 200000 in
/-- All n in [1, 100000] reach 1 in ≤ 1000 steps. Machine-verified. -/
theorem collatz_verified_100000 :
    ∀ n ∈ Finset.range 100001, n ≥ 1 → reachesOneIn n 1000 = true := by
  native_decide

end Collatz
