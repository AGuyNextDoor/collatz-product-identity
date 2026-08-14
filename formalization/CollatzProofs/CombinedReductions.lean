/-
Combined reductions: bundling iterated contraction + rigidity.
-/
import CollatzProofs.SpectralIterated
import CollatzProofs.RigidityFromGap
import Mathlib.Tactic

namespace Collatz

/-- **Master theorem combining spectral gap consequences**. -/
theorem master_spectral_gap_consequences
    {α : Type*} [Zero α]
    (q : α → ℝ) (L : α → α) (W : α → Prop)
    (c : ℝ) (hc_nn : 0 ≤ c) (hc_lt_one : c < 1)
    (h_W_zero : W 0)
    (h_inv : ∀ f, W f → W (L f))
    (h_step : ∀ f, W f → q (L f) ≤ c * q f)
    (h_q_nn : ∀ f, W f → 0 ≤ q f)
    (hq_zero_iff : ∀ f, W f → (q f = 0 ↔ f = 0)) :
    (∀ t f, W f → q (L^[t] f) ≤ c^t * q f) ∧
    (∀ f, W f → L f = f → f = 0) := by
  refine ⟨?_, ?_⟩
  · intro t f hf
    exact iterated_contraction_of_single q L W c hc_nn h_inv h_step h_q_nn t f hf
  · intro f hf hinv
    have h_q_zero : q (0 : α) = 0 := (hq_zero_iff 0 h_W_zero).mpr rfl
    exact rigidity_from_contraction q L W c hc_nn hc_lt_one h_q_zero hq_zero_iff h_q_nn h_step f hf hinv

end Collatz
