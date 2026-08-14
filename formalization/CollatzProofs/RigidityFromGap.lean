/-
Abstract version of `furstenberg_partition_rigidity` from spectral gap.

Theorem: if L is a linear operator on a normed space V, and L contracts strictly
mean-zero elements by factor c < 1, then any T-invariant probability is zero
in the mean-zero subspace.

This is exactly the argument Janik invokes in ArithmeticRigidity.lean:216 — once
spectral_gap_transfer is proven, this rigidity follows mechanically.
-/
import Mathlib.Tactic

namespace Collatz

/-- Abstract rigidity from contraction: if L f = f and ‖L g‖ ≤ c · ‖g‖ for all g
    in a subspace, with c < 1, then in particular f = 0 if it lies in that subspace. -/
theorem rigidity_from_contraction
    {α : Type*} [Zero α]
    (q : α → ℝ) (L : α → α) (W : α → Prop)
    (c : ℝ) (hc_pos : 0 ≤ c) (hc_lt_one : c < 1)
    (h_zero : q 0 = 0)
    (hq_zero_iff : ∀ f, W f → (q f = 0 ↔ f = 0))
    (h_q_nn : ∀ f, W f → 0 ≤ q f)
    (h_step : ∀ f, W f → q (L f) ≤ c * q f)
    (f : α) (hWf : W f) (hinv : L f = f) :
    f = 0 := by
  -- Step 1: q (L f) ≤ c * q f
  have h1 : q (L f) ≤ c * q f := h_step f hWf
  -- Step 2: L f = f, so q (L f) = q f
  have h2 : q (L f) = q f := by rw [hinv]
  -- Step 3: q f ≤ c * q f, with q f ≥ 0
  have h3 : q f ≤ c * q f := h2 ▸ h1
  have hq_nn : 0 ≤ q f := h_q_nn f hWf
  -- Step 4: q f = 0 (since c < 1 and q f ≥ 0)
  have hq_eq : q f = 0 := by
    by_contra hne
    have hq_pos : 0 < q f := lt_of_le_of_ne hq_nn (Ne.symm hne)
    have : q f - c * q f ≤ 0 := by linarith
    have : (1 - c) * q f ≤ 0 := by linarith [(by ring : (1 - c) * q f = q f - c * q f)]
    have h1c_pos : 0 < 1 - c := by linarith
    nlinarith
  -- Step 5: q f = 0 → f = 0 via h_q_zero_iff
  exact (hq_zero_iff f hWf).mp hq_eq

end Collatz
