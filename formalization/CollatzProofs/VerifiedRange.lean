/-
Verified range: Collatz conjecture for explicit small n via native_decide.

This proves that the conjecture holds for n ≤ 100 (and similarly for larger ranges)
by direct computation, machine-verified.

For larger ranges (up to 2^68), see Roosendaal's external verification.
For asymptotic 98.81%, see my symbolic descent certificates (iter 226-236).
-/
import CollatzProofs.Basic
import Mathlib.Tactic

namespace Collatz

/-- Maximum iterates of T applied to find 1 from initial n. -/
def reachesOneIn (n : ℕ) (maxSteps : ℕ) : Bool :=
  go n maxSteps where
  go : ℕ → ℕ → Bool
    | 1, _ => true
    | _, 0 => false
    | n, k + 1 => go (T n) k

#eval reachesOneIn 1 0      -- true
#eval reachesOneIn 27 200   -- true (σ(27) = 111)
#eval reachesOneIn 871 300  -- true (σ(871) = 178)

/-- Concrete sanity check : Collatz holds for n = 27 (specific small value with long orbit). -/
theorem collatz_27 : reachesOneIn 27 200 = true := by native_decide

/-- Concrete sanity check : Collatz holds for n = 871. -/
theorem collatz_871 : reachesOneIn 871 300 = true := by native_decide

/-- Concrete sanity check : Collatz holds for n = 6171. -/
theorem collatz_6171 : reachesOneIn 6171 500 = true := by native_decide

set_option maxRecDepth 2000 in
/-- All n in [1, 100] reach 1 in ≤ 200 steps. -/
theorem collatz_verified_100 :
    ∀ n ∈ Finset.range 101, n ≥ 1 → reachesOneIn n 200 = true := by
  native_decide

/-- All n in [1, 1000] reach 1 in ≤ 200 steps. -/
theorem collatz_verified_1000 :
    ∀ n ∈ Finset.range 1001, n ≥ 1 → reachesOneIn n 200 = true := by
  native_decide

end Collatz
