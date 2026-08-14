/-
Conditional reductions: theorems that hold IF certain hypotheses are proven.

These formalize the "if spectral_gap_transfer is proven, then X follows"
arguments that appear in Janik's repo as sorrys.

The key insight: Janik's exploratory sorrys are mostly *consequences* of the
single primary sorry `spectral_gap_transfer`. We prove these reductions
abstractly so that closing the primary sorry would automatically close
the exploratory ones.
-/
import Mathlib.Tactic

namespace Collatz

/-! ## Theorem: spectral gap → no non-trivial fixed elements at each level

This abstracts Janik's `spectral_gap_implies_furstenberg` (modulo packaging).
The proof is the standard spectral-gap-eliminates-fixed-points argument.
-/

/-- Spectral gap rules out non-trivial fixed elements at each level. -/
theorem no_nontrivial_fixed_at_each_level
    {α : ℕ → Type*}
    (L : ∀ n, α n → α n) (W : ∀ n, α n → Prop) (Z : ∀ n, α n)
    (q : ∀ n, α n → ℝ) (c : ℝ) (hc_lt_one : c < 1)
    (h_step : ∀ n f, W n f → q n (L n f) ≤ c * q n f)
    (h_q_nn : ∀ n f, W n f → 0 ≤ q n f)
    (h_q_zero : ∀ n f, W n f → q n f = 0 → f = Z n) :
    ∀ n f, W n f → L n f = f → f = Z n := by
  intro n f hWf hinv
  have h1 : q n (L n f) ≤ c * q n f := h_step n f hWf
  have h2 : q n (L n f) = q n f := by rw [hinv]
  have h3 : q n f ≤ c * q n f := h2 ▸ h1
  have hq_nn : 0 ≤ q n f := h_q_nn n f hWf
  have hq_eq_zero : q n f = 0 := by
    by_contra hne
    have hq_pos : 0 < q n f := lt_of_le_of_ne hq_nn (Ne.symm hne)
    nlinarith
  exact h_q_zero n f hWf hq_eq_zero

end Collatz
