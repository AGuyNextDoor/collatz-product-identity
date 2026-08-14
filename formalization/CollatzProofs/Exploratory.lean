/-
# Exploratory sketches — CONTAINS `sorry`.

**This file is deliberately quarantined from the rest of the development.**

Every other module in `CollatzProofs` compiles without `sorry`. The declarations
below are *unproved sketches* kept for documentation: they record the intended
bridge from Conjecture 395.1 to a boundedness statement, but the proof is not
supplied. Nothing else in the project imports this file, and no `sorry`-free
result depends on it.

If you are auditing this repository, this is the file to ignore — or to attack.
-/
import CollatzProofs.CorrectionRatio
import Mathlib.Tactic

namespace Collatz

/-- Conjecture 395.1 (iter 392-401, empirically checked on 10^7 integers):
    the correction term is bounded by `C* · n · 3^ν₃` with `C* ≈ 0.253`.

    This is a `Prop`-valued definition, not a theorem: it states the conjecture,
    it does not prove it. -/
def Conjecture_395_1 (C_star : ℚ) : Prop :=
  ∀ n t : ℕ, n ≥ 1 → (correction n t : ℚ) ≤ C_star * n * (3 ^ nu3 n t)

/-- **UNPROVED SKETCH (`sorry`).** Intended statement: if Conjecture 395.1 holds
    for some `C* ≥ 0`, then every orbit is bounded.

    The argument sketched in the comments below requires the walk-divergence
    chain (`seq_eq_one_of_pow_bound` in Janik's development), which is itself
    unproved. The bound produced here is a placeholder and the final step is
    `sorry`. Do not cite this as a result. -/
theorem collatz_from_conjecture_395_1
    (C_star : ℚ) (hC : 0 ≤ C_star) (hconj : Conjecture_395_1 C_star) :
    ∀ n : ℕ, n ≥ 1 → ∃ B : ℕ, ∀ t, collatzSeq n t ≤ B := by
  intro n hn
  -- The key observation: collatzSeq * 2^ν₂ ≤ (n + C* * n) * 3^ν₃
  -- For the walk to diverge to +∞, 2^ν₂ / 3^ν₃ → ∞,
  -- so collatzSeq ≤ (1+C*) * n * 3^ν₃ / 2^ν₂ → 0, meaning bounded.
  -- This needs the full Janik chain via walk divergence — left unproved.
  use (Int.toNat (Int.ofNat (Nat.succ n) * Int.ofNat (Nat.succ n)))
  intro t
  sorry

end Collatz
