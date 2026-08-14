/-
The Collatz identity: collatzSeq(n,t) * 2^ν₂ = n * 3^ν₃ + correction(n,t).
This is the foundational identity used in Janik's proof attempt.
-/
import CollatzProofs.Basic
import Mathlib.Tactic

namespace Collatz

/-- Iterate of T. -/
def collatzSeq (n : ℕ) (t : ℕ) : ℕ := (T^[t]) n

/-- Counts of even/odd steps along orbit. -/
def nu2 (n : ℕ) : ℕ → ℕ
  | 0 => 0
  | t + 1 => nu2 n t + (if (collatzSeq n t) % 2 = 0 then 1 else 0)

def nu3 (n : ℕ) : ℕ → ℕ
  | 0 => 0
  | t + 1 => nu3 n t + (if (collatzSeq n t) % 2 = 1 then 1 else 0)

/-- Partition lemma: ν₂ + ν₃ = t. -/
theorem nu2_add_nu3 (n : ℕ) : ∀ t, nu2 n t + nu3 n t = t := by
  intro t
  induction t with
  | zero => simp [nu2, nu3]
  | succ t ih =>
    simp only [nu2, nu3]
    rcases Nat.lt_or_ge (collatzSeq n t % 2) 1 with h | h
    · -- even step
      have h0 : collatzSeq n t % 2 = 0 := Nat.lt_one_iff.mp h
      simp [h0]; omega
    · -- odd step
      have h1 : collatzSeq n t % 2 = 1 := by
        have := Nat.mod_lt (collatzSeq n t) (by norm_num : (0:ℕ) < 2)
        omega
      simp [h1]; omega

/-- σ(27) = 111. Sanity check that our definitions match. -/
example : (T^[111]) 27 = 1 := by native_decide

end Collatz
