/-
Proof of `spectral_gap_iterated` from `spectral_gap_transfer` by induction on t.

This is a reusable lemma : if a linear operator L : V → V on a vector space with
norm ‖·‖ satisfies ‖L f‖² ≤ c · ‖f‖² for all f in some invariant subspace W,
then ‖L^t f‖² ≤ c^t · ‖f‖² for all f ∈ W.

We prove this in abstract, then it specializes to Collatz's spectral gap.

NB: this would directly close one of Janik's exploratory sorrys
(spectral_gap_iterated in CollatzLean/SpectralGap.lean:299).
-/
import Mathlib.Tactic

namespace Collatz

/-- Abstract lemma: from single-step contraction, derive iterated contraction.

    Suppose:
    - W ⊆ V is invariant under L: ∀ x ∈ W, L x ∈ W.
    - For all f ∈ W: q (L f) ≤ c · q f.

    Then for all t ≥ 0 and f ∈ W: q (L^t f) ≤ c^t · q f.
-/
theorem iterated_contraction_of_single
    {α : Type*} (q : α → ℝ) (L : α → α) (W : α → Prop)
    (c : ℝ) (hc : 0 ≤ c)
    (h_inv : ∀ f, W f → W (L f))
    (h_step : ∀ f, W f → q (L f) ≤ c * q f)
    (h_q_nn : ∀ f, W f → 0 ≤ q f)
    (t : ℕ) (f : α) (hf : W f) :
    q (L^[t] f) ≤ c^t * q f := by
  induction t with
  | zero =>
    simp [Function.iterate_zero, Function.id_def]
  | succ k ih =>
    -- L^[k+1] f = L (L^[k] f)
    rw [Function.iterate_succ', Function.comp_apply]
    -- W (L^[k] f) by induction on invariance
    have hLk : W (L^[k] f) := by
      clear ih
      induction k with
      | zero => simpa using hf
      | succ k' ih' =>
        rw [Function.iterate_succ', Function.comp_apply]
        exact h_inv _ ih'
    -- q (L (L^[k] f)) ≤ c * q (L^[k] f)
    calc q (L (L^[k] f))
        ≤ c * q (L^[k] f) := h_step _ hLk
      _ ≤ c * (c^k * q f) := by
          have : q (L^[k] f) ≤ c^k * q f := ih
          have : c * q (L^[k] f) ≤ c * (c^k * q f) :=
            mul_le_mul_of_nonneg_left this hc
          linarith
      _ = c^(k+1) * q f := by ring

end Collatz
