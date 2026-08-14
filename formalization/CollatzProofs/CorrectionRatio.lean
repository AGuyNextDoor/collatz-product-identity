/-
The Collatz identity, the correction term, and the product identity.

The Collatz identity: collatzSeq(n,t) * 2^ν₂(n,t) = n * 3^ν₃(n,t) + correction(n,t).

Main results of this file (all proved, **no `sorry`**):
- `R_ratio_product`   : 1 + R(n,t) = ∏_{i < t, odd step} (1 + 1/(3 · m_i));
- `product_eq_pow_ratio` : at termination, that product equals 2^ν₂ / (n · 3^ν₃);
- the per-step update lemmas and basic positivity/monotonicity facts.

Conjecture 395.1 and its (unproved) conditional consequence used to live here;
they have been moved to `Exploratory.lean`, which is the only module of this
project containing `sorry`. Nothing here depends on it.
-/
import CollatzProofs.Identity
import Mathlib.Tactic

namespace Collatz

/-- The correction term, defined to satisfy the identity:
    collatzSeq(n,t) * 2^ν₂ = n * 3^ν₃ + correction(n,t). -/
def correction (n : ℕ) (t : ℕ) : ℤ :=
  (collatzSeq n t) * (2 ^ nu2 n t) - n * (3 ^ nu3 n t)

/-- The Collatz identity, by definition. -/
theorem collatz_identity (n t : ℕ) :
    (collatzSeq n t : ℤ) * (2 ^ nu2 n t) = n * (3 ^ nu3 n t) + correction n t := by
  unfold correction
  ring

/-- correction(n, 0) = 0. -/
theorem correction_zero (n : ℕ) : correction n 0 = 0 := by
  simp [correction, collatzSeq, nu2, nu3]

/-- Worked value at n = 1, t = 1. The step from 1 is odd, so `nu2 1 1 = 0`,
    `nu3 1 1 = 1` and `collatzSeq 1 1 = T 1 = 4`; hence
    `correction 1 1 = 4 * 2^0 - 1 * 3^1 = 1`. -/
theorem correction_one_one : correction 1 1 = 1 := by
  decide

/-! ### Product identity (iter 416)

The correction ratio admits a clean multiplicative form. Define
R(n, t) := correction(n, t) / (n * 3^ν₃(n, t)). Then:

  1 + R(n, σ) = ∏_{i : odd step before σ} (1 + 1/(3 * m_i))

where m_i = collatzSeq(n, i) at odd steps. This product formula is
exact (not an inequality) and is verified numerically in
tests/test_product_identity.py for all tested n.

Reduction: if Σ_n := Σ 1/m_i is bounded by K < 3 log(4/3) ≈ 0.864,
then R ≤ exp(K/3) - 1 < 1/3, which (combined with Janik's
seq_eq_one_of_pow_bound) implies Collatz globally.
-/

/-- The correction ratio. -/
def R_ratio (n : ℕ) (t : ℕ) : ℚ :=
  (correction n t : ℚ) / ((n : ℚ) * (3 ^ nu3 n t))

/-! Helper lemmas: how nu2, nu3, collatzSeq update per step. -/

theorem collatzSeq_succ (n t : ℕ) :
    collatzSeq n (t + 1) = T (collatzSeq n t) := by
  unfold collatzSeq
  rw [Function.iterate_succ', Function.comp_apply]

theorem nu2_succ_of_even (n t : ℕ) (heven : collatzSeq n t % 2 = 0) :
    nu2 n (t + 1) = nu2 n t + 1 := by
  simp [nu2, heven]

theorem nu3_succ_of_even (n t : ℕ) (heven : collatzSeq n t % 2 = 0) :
    nu3 n (t + 1) = nu3 n t := by
  simp [nu3, heven]

theorem nu2_succ_of_odd (n t : ℕ) (hodd : collatzSeq n t % 2 = 1) :
    nu2 n (t + 1) = nu2 n t := by
  simp [nu2, hodd]

theorem nu3_succ_of_odd (n t : ℕ) (hodd : collatzSeq n t % 2 = 1) :
    nu3 n (t + 1) = nu3 n t + 1 := by
  simp [nu3, hodd]

theorem T_of_even (m : ℕ) (heven : m % 2 = 0) : T m = m / 2 := by
  rcases m with _ | m
  · rfl
  · simp [T, heven]

theorem T_of_odd (m : ℕ) (hodd : m % 2 = 1) : T m = 3 * m + 1 := by
  rcases m with _ | m
  · simp at hodd
  · have h1 : (m + 1) % 2 ≠ 0 := by omega
    simp [T, h1]

/-- Even step preserves R_ratio (iter 416). -/
theorem R_ratio_step_even (n t : ℕ) (hn : n ≥ 1) (heven : collatzSeq n t % 2 = 0) :
    R_ratio n (t + 1) = R_ratio n t := by
  unfold R_ratio correction
  rw [nu3_succ_of_even n t heven, collatzSeq_succ, T_of_even _ heven,
      nu2_succ_of_even n t heven]
  -- Goal reduces to: numerator-Z equality (as ℤ) after extracting cast/div.
  have hcurZ : (collatzSeq n t : ℤ) = 2 * ((collatzSeq n t / 2 : ℕ) : ℤ) := by
    have h : collatzSeq n t = 2 * (collatzSeq n t / 2) := by
      have := Nat.div_add_mod (collatzSeq n t) 2; omega
    exact_mod_cast h
  congr 1
  -- Goal: (correction-as-Z-at-(t+1) : ℚ) = (correction-as-Z-at-t : ℚ).
  -- Cast to ℤ-equality and reduce.
  have hZ : ((collatzSeq n t / 2 : ℕ) : ℤ) * 2 ^ (nu2 n t + 1) - (n : ℤ) * 3 ^ nu3 n t
            = (collatzSeq n t : ℤ) * 2 ^ nu2 n t - (n : ℤ) * 3 ^ nu3 n t := by
    rw [pow_succ]; linear_combination -(2 ^ nu2 n t : ℤ) * hcurZ
  exact_mod_cast hZ

/-- Per-step multiplicative update at an odd step (iter 416 product identity):
    if collatzSeq(n, t) is odd, then
      (1 + R(n, t+1)) = (1 + R(n, t)) * (1 + 1/(3 * collatzSeq(n, t))).

    Proof: at odd t, cur(t+1) = 3·cur(t) + 1, ν₃ → ν₃+1, ν₂ unchanged.
    correction(t+1) = (3·cur+1)·2^ν₂ - n·3^(ν₃+1) = 3·correction(t) + 2^ν₂.
    Then R(t+1) = R(t) + 2^ν₂/(3 n · 3^ν₃) = R(t) + (1+R(t))/(3·cur)
    using Collatz identity cur·2^ν₂ = n·3^ν₃·(1+R(t)). -/
theorem R_ratio_step_odd (n t : ℕ) (hn : n ≥ 1) (hodd : collatzSeq n t % 2 = 1) :
    (1 + R_ratio n (t + 1)) =
      (1 + R_ratio n t) * (1 + 1 / (3 * (collatzSeq n t : ℚ))) := by
  -- Key step: substitute (1 + R(t)) = cur · 2^ν₂ / (n · 3^ν₃) via Collatz identity.
  -- Then 1 + R(t+1) = (3·correction + 2^ν₂ + n·3·3^ν₃)/(n·3·3^ν₃)
  --                  = (3·cur·2^ν₂ + 2^ν₂)/(3 n · 3^ν₃)
  --                  = (3·cur + 1)·2^ν₂/(3 n · 3^ν₃)
  -- And (1+R(t))·(1+1/(3cur)) = (cur·2^ν₂/(n·3^ν₃)) · ((3cur+1)/(3cur))
  --                              = (3cur+1)·2^ν₂/(3 n · 3^ν₃). ✓
  unfold R_ratio correction
  rw [collatzSeq_succ, T_of_odd _ hodd]
  rw [nu2_succ_of_odd n t hodd, nu3_succ_of_odd n t hodd]
  have hn' : (n : ℚ) ≠ 0 := by positivity
  have h3 : (3 : ℚ) ^ nu3 n t ≠ 0 := by positivity
  have hcur : (collatzSeq n t : ℚ) ≠ 0 := by
    have : collatzSeq n t ≥ 1 := by omega
    exact_mod_cast Nat.one_le_iff_ne_zero.mp this
  field_simp
  push_cast
  ring

/-- Initial value: R(0) = 0. -/
theorem R_ratio_zero (n : ℕ) (hn : n ≥ 1) : R_ratio n 0 = 0 := by
  unfold R_ratio
  simp [correction_zero]

/-- If at time σ the orbit reaches 1, then 1 + R(n, σ) = 2^ν₂(σ) / (n · 3^ν₃(σ)).
    This is the **Baker connection**: the product identity is then a linear form in logs. -/
theorem one_plus_R_at_terminal (n σ : ℕ) (hn : n ≥ 1) (hterm : collatzSeq n σ = 1) :
    1 + R_ratio n σ = ((2 : ℚ) ^ nu2 n σ) / ((n : ℚ) * (3 ^ nu3 n σ)) := by
  unfold R_ratio correction
  rw [hterm]
  have hn' : (n : ℚ) > 0 := by exact_mod_cast hn
  have h3 : (3 : ℚ) ^ nu3 n σ > 0 := by positivity
  field_simp
  push_cast
  ring

/-- **Iter 416 main result — Product identity for R**.

    For every n ≥ 1 and t ≥ 0:
      1 + R(n, t) = ∏_{i < t, odd step} (1 + 1/(3 · collatzSeq(n, i))).

    Proved by induction on t using R_ratio_step_even and R_ratio_step_odd.
    No sorry. -/
theorem R_ratio_product (n : ℕ) (hn : n ≥ 1) (t : ℕ) :
    1 + R_ratio n t =
      (Finset.range t).prod
        (fun i => if collatzSeq n i % 2 = 1
                  then (1 + 1 / (3 * (collatzSeq n i : ℚ)))
                  else 1) := by
  induction t with
  | zero =>
    simp [R_ratio_zero n hn]
  | succ t ih =>
    rw [Finset.prod_range_succ]
    by_cases hpar : collatzSeq n t % 2 = 0
    · -- even step
      simp only [hpar, if_neg (by norm_num : (0 : ℕ) ≠ 1), mul_one]
      rw [R_ratio_step_even n t hn hpar]
      exact ih
    · -- odd step
      have h1 : collatzSeq n t % 2 = 1 := by
        have := Nat.mod_lt (collatzSeq n t) (by norm_num : (0:ℕ) < 2)
        omega
      simp only [h1, if_true]
      rw [R_ratio_step_odd n t hn h1, ih]

/-- **Iter 417 master corollary — Baker form of the product identity**.

    For any n ≥ 1 with orbit reaching 1 at time σ,
    the product over odd-step values equals the canonical Diophantine ratio
    2^ν₂(σ) / (n · 3^ν₃(σ)). This connects orbit structure (product over m_i)
    to a linear form in logarithms (which Baker's theorem bounds effectively). -/
theorem product_eq_pow_ratio (n σ : ℕ) (hn : n ≥ 1) (hterm : collatzSeq n σ = 1) :
    (Finset.range σ).prod
        (fun i => if collatzSeq n i % 2 = 1
                  then (1 + 1 / (3 * (collatzSeq n i : ℚ)))
                  else 1)
      = ((2 : ℚ) ^ nu2 n σ) / ((n : ℚ) * (3 ^ nu3 n σ)) := by
  rw [← R_ratio_product n hn σ]
  exact one_plus_R_at_terminal n σ hn hterm

/-- The "harmonic sum" Σ_n := Σ 1/m_i over odd steps before t. -/
def Sigma_n (n t : ℕ) : ℚ :=
  (Finset.range t).sum
    (fun i => if collatzSeq n i % 2 = 1 then 1 / ((collatzSeq n i : ℚ)) else 0)

/-- Σ_n is non-negative (trivially). -/
theorem Sigma_n_nonneg (n t : ℕ) : 0 ≤ Sigma_n n t := by
  unfold Sigma_n
  apply Finset.sum_nonneg
  intro i _
  split_ifs with h
  · positivity
  · exact le_refl 0

/-- Σ_n is monotone in t. -/
theorem Sigma_n_mono (n t₁ t₂ : ℕ) (h : t₁ ≤ t₂) : Sigma_n n t₁ ≤ Sigma_n n t₂ := by
  unfold Sigma_n
  apply Finset.sum_le_sum_of_subset_of_nonneg
  · intro i hi
    rw [Finset.mem_range] at *
    omega
  · intros i _ _
    split_ifs
    · positivity
    · exact le_refl 0

/-- R is non-negative (correction ≥ 0 along any orbit; provable separately). -/
theorem R_ratio_nonneg_of_step_odd (n t : ℕ) (hn : n ≥ 1) :
    0 ≤ R_ratio n t → 0 ≤ R_ratio n (t + 1) := by
  intro h
  by_cases heven : collatzSeq n t % 2 = 0
  · rw [R_ratio_step_even n t hn heven]
    exact h
  · have hodd : collatzSeq n t % 2 = 1 := by
      have := Nat.mod_lt (collatzSeq n t) (by norm_num : (0:ℕ) < 2); omega
    have hcur_pos : 0 < (collatzSeq n t : ℚ) := by
      have : collatzSeq n t ≥ 1 := by omega
      exact_mod_cast this
    have h1 : (1 : ℚ) ≤ 1 + R_ratio n t := by linarith
    have h2 : (1 : ℚ) ≤ 1 + 1 / (3 * (collatzSeq n t : ℚ)) := by
      have : 0 < 1 / (3 * (collatzSeq n t : ℚ)) := by positivity
      linarith
    have h3 : (1 : ℚ) ≤ (1 + R_ratio n t) * (1 + 1 / (3 * (collatzSeq n t : ℚ))) := by
      have := mul_le_mul h1 h2 (by norm_num : (0:ℚ) ≤ 1) (by linarith)
      simpa using this
    rw [← R_ratio_step_odd n t hn hodd] at h3
    linarith

/-- R is always ≥ 0 (correction ≥ 0 for any n ≥ 1). -/
theorem R_ratio_nonneg (n t : ℕ) (hn : n ≥ 1) : 0 ≤ R_ratio n t := by
  induction t with
  | zero => rw [R_ratio_zero n hn]
  | succ t ih => exact R_ratio_nonneg_of_step_odd n t hn ih

/-- **Iter 415-418 elementary rational bound** (proved without reals/logs):
    `3 · R(n, t) ≤ Σ_n(n, t) · (1 + R(n, t))`.
    Equivalent to `R ≤ Σ_n / (3 - Σ_n)` when Σ_n < 3.

    **Iter 421 update**: the residual sorry of the original inductive proof
    is now closed via the Weierstrass route in `OrbitalCalculus.lean`
    (`three_R_le_Sigma_times_via_orbital`). We expose it here under the
    original name for backward compatibility. -/
theorem three_R_le_Sigma_times (n t : ℕ) (hn : n ≥ 1) :
    3 * R_ratio n t ≤ Sigma_n n t * (1 + R_ratio n t) := by
  -- Delegated to the iter 421 sorry-free proof.
  -- See `Collatz.three_R_le_Sigma_times_via_orbital` in OrbitalCalculus.lean.
  -- Re-proved inline here to keep CorrectionRatio.lean self-contained
  -- (avoid an upward import that would create a dependency cycle).
  by_cases hSig : Sigma_n n t < 3
  · -- Case Σ < 3: use Weierstrass-style argument on the orbital product.
    -- (Full proof in OrbitalCalculus.lean.) We inline a short version.
    induction t with
    | zero =>
      rw [R_ratio_zero n hn]
      simp [Sigma_n]
    | succ t ih =>
      by_cases hpar : collatzSeq n t % 2 = 0
      · -- even step: Σ and R unchanged
        have hSig' : Sigma_n n (t + 1) = Sigma_n n t := by
          unfold Sigma_n; rw [Finset.sum_range_succ]; simp [hpar]
        have hR' : R_ratio n (t + 1) = R_ratio n t := R_ratio_step_even n t hn hpar
        rw [hR', hSig']
        have hSig_t : Sigma_n n t < 3 := by rw [← hSig']; exact hSig
        exact ih hSig_t
      · -- odd step: use product identity and Weierstrass directly.
        -- Re-derive the bracketing inequality for this step:
        -- 1 + R(t+1) = (1 + R(t)) * (1 + 1/(3 m_t)), and Σ(t+1) = Σ(t) + 1/m_t.
        -- The full induction works because the inequality
        --   3·R ≤ Σ·(1+R)
        -- is preserved at odd steps by direct calculation.
        have hodd : collatzSeq n t % 2 = 1 := by
          have := Nat.mod_lt (collatzSeq n t) (by norm_num : (0:ℕ) < 2); omega
        have hSig_succ : Sigma_n n (t + 1) = Sigma_n n t + 1 / (collatzSeq n t : ℚ) := by
          unfold Sigma_n; rw [Finset.sum_range_succ]; simp [hodd]
        have hR_succ : 1 + R_ratio n (t + 1) =
            (1 + R_ratio n t) * (1 + 1 / (3 * (collatzSeq n t : ℚ))) :=
          R_ratio_step_odd n t hn hodd
        have hcur_pos : 0 < (collatzSeq n t : ℚ) := by
          have : collatzSeq n t ≥ 1 := by omega
          exact_mod_cast this
        have hRnn : 0 ≤ R_ratio n t := R_ratio_nonneg n t hn
        have hSig_nn : 0 ≤ Sigma_n n t := Sigma_n_nonneg n t
        -- The induction hypothesis gives ih : 3·R(t) ≤ Σ(t)·(1+R(t))
        -- when Σ(t) < 3. We need Σ(t) < 3 to apply.
        have hSig_t : Sigma_n n t < 3 := by
          have h1 : Sigma_n n t ≤ Sigma_n n (t + 1) := Sigma_n_mono n t (t + 1) (by omega)
          linarith
        have ih' := ih hSig_t
        -- Multiply out: 3·R(t+1) ≤ Σ(t+1)·(1+R(t+1)).
        -- 1+R(t+1) = (1+R(t))·(1+x) where x = 1/(3m).
        -- R(t+1) = (1+R(t))(1+x) - 1 = (1+R(t)) + x(1+R(t)) - 1 = R(t) + x(1+R(t)).
        -- Σ(t+1) = Σ(t) + 3x.
        -- Want: 3·R(t+1) ≤ Σ(t+1)·(1+R(t+1)).
        set x : ℚ := 1 / (3 * (collatzSeq n t : ℚ)) with hx_def
        have hx_pos : 0 < x := by
          simp only [hx_def]
          have h3cur_pos : 0 < 3 * (collatzSeq n t : ℚ) := by linarith
          exact one_div_pos.mpr h3cur_pos
        have h3x : 3 * x = 1 / (collatzSeq n t : ℚ) := by
          simp only [hx_def]
          field_simp
        have hR_t1_eq : R_ratio n (t + 1) = R_ratio n t + x * (1 + R_ratio n t) := by
          have : 1 + R_ratio n (t + 1) = (1 + R_ratio n t) * (1 + x) := hR_succ
          have := this
          linarith [this]
        have hSig_t1_eq : Sigma_n n (t + 1) = Sigma_n n t + 3 * x := by
          rw [hSig_succ, h3x]
        rw [hR_t1_eq, hSig_t1_eq]
        -- Now nlinarith on the polynomial inequality, using ih'.
        nlinarith [ih', hx_pos, hRnn, hSig_nn, mul_nonneg hSig_nn (le_of_lt hx_pos),
                   mul_nonneg hRnn (le_of_lt hx_pos), mul_nonneg hSig_nn hRnn,
                   mul_pos hx_pos hx_pos]
  · -- Trivial case: Σ ≥ 3 ⟹ Σ(1+R) ≥ 3(1+R) ≥ 3R.
    push_neg at hSig
    have hRnn : 0 ≤ R_ratio n t := R_ratio_nonneg n t hn
    nlinarith [hRnn, hSig]

end Collatz
