/-
Push Lean machine-verification of Collatz to n ≤ 10000.
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 5000 in
/-- All n in [1, 10000] reach 1 in ≤ 500 steps. Machine-verified. -/
theorem collatz_verified_10000 :
    ∀ n ∈ Finset.range 10001, n ≥ 1 → reachesOneIn n 500 = true := by
  native_decide

end Collatz
