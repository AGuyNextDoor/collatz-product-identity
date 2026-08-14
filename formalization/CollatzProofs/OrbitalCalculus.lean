/-
# Orbital Calculus — New mathematical objects for the Collatz conjecture.

Companion to `NEW_MATHEMATICS_LANGUAGE.md`. Introduces:
- the orbital zeta function `M_n` (moment function of the orbital measure),
- the orbital product (multiplicative form of `1 + R`),
- the (rational) step potential,
- the Universal Moment Bound (UMB) as a `Prop`,
- a Bernoulli-style lower bound `R(n,t) ≥ Σ_n(n,t)/3` (new, complements the
  existing `three_R_le_Sigma_times` upper bound).

Builds on `CorrectionRatio.lean` (the iter 415–418 product identity work).
All theorems proved without `sorry`.
-/
import CollatzProofs.CorrectionRatio
import Mathlib.Tactic

namespace Collatz

/-! ## §2. The orbital zeta function.

`M_n n t k = Σ_{i < t, m_i odd} 1 / m_i^k` is the k-th moment of the orbital
measure (Definition 2.1 of NEW_MATHEMATICS_LANGUAGE.md).

Special values:
- `M_n n t 0 = nu3 n t` (Proposition 2.3).
- `M_n n t 1 = Sigma_n n t` (matches iter 419 notation).
-/

/-- k-th orbital moment up to horizon t. -/
def M_n (n t k : ℕ) : ℚ :=
  (Finset.range t).sum
    (fun i => if collatzSeq n i % 2 = 1
              then 1 / ((collatzSeq n i : ℚ) ^ k)
              else 0)

/-- M_n at s=0 equals the count of odd steps (= mass of the orbital measure). -/
theorem M_n_zero_eq_nu3 (n t : ℕ) : M_n n t 0 = (nu3 n t : ℚ) := by
  induction t with
  | zero => simp [M_n, nu3]
  | succ t ih =>
    unfold M_n
    rw [Finset.sum_range_succ]
    by_cases h : collatzSeq n t % 2 = 1
    · -- odd step: contributes 1/m^0 = 1; nu3 increments by 1.
      rw [nu3_succ_of_odd n t h]
      have hcur : ((collatzSeq n t : ℚ)) ^ 0 = 1 := by simp
      rw [if_pos h]
      rw [show (1 : ℚ) / ((collatzSeq n t : ℚ) ^ 0) = 1 by rw [hcur]; norm_num]
      have ih' : M_n n t 0 = (nu3 n t : ℚ) := ih
      unfold M_n at ih'
      rw [ih']
      push_cast; ring
    · -- even step: contributes 0; nu3 unchanged.
      have heven : collatzSeq n t % 2 = 0 := by
        have := Nat.mod_lt (collatzSeq n t) (by norm_num : (0:ℕ) < 2); omega
      rw [nu3_succ_of_even n t heven, if_neg h]
      have ih' : M_n n t 0 = (nu3 n t : ℚ) := ih
      unfold M_n at ih'
      rw [ih']
      ring

/-- M_n at s=1 equals the harmonic-style sum Σ_n introduced in iter 419. -/
theorem M_n_one_eq_Sigma_n (n t : ℕ) : M_n n t 1 = Sigma_n n t := by
  unfold M_n Sigma_n
  apply Finset.sum_congr rfl
  intros i _
  split_ifs
  · simp
  · rfl

/-- All orbital moments are non-negative. -/
theorem M_n_nonneg (n t k : ℕ) : 0 ≤ M_n n t k := by
  unfold M_n
  apply Finset.sum_nonneg
  intros i _
  split_ifs
  · positivity
  · exact le_refl 0

/-- M_n is monotone non-decreasing in the horizon t. -/
theorem M_n_mono_in_t (n k : ℕ) {t₁ t₂ : ℕ} (h : t₁ ≤ t₂) :
    M_n n t₁ k ≤ M_n n t₂ k := by
  unfold M_n
  apply Finset.sum_le_sum_of_subset_of_nonneg
  · intros i hi
    rw [Finset.mem_range] at *
    omega
  · intros i _ _
    split_ifs
    · positivity
    · exact le_refl 0

/-! ## §3. The orbital product.

`orbitalProduct n t = Π_{i < t, m_i odd} (1 + 1/(3 m_i))`.
By the iter 416-418 product identity, equals `1 + R(n, t)`. -/

/-- The orbital product, a finite product over the orbit horizon. -/
def orbitalProduct (n t : ℕ) : ℚ :=
  (Finset.range t).prod
    (fun i => if collatzSeq n i % 2 = 1
              then (1 + 1 / (3 * (collatzSeq n i : ℚ)))
              else 1)

/-- Direct restatement of `R_ratio_product` (iter 416-418):
    the orbital product equals 1 + R(n, t). -/
theorem orbitalProduct_eq_one_plus_R (n : ℕ) (hn : n ≥ 1) (t : ℕ) :
    orbitalProduct n t = 1 + R_ratio n t := by
  unfold orbitalProduct
  exact (R_ratio_product n hn t).symm

theorem orbitalProduct_pos (n : ℕ) (hn : n ≥ 1) (t : ℕ) :
    0 < orbitalProduct n t := by
  rw [orbitalProduct_eq_one_plus_R n hn t]
  have := R_ratio_nonneg n t hn
  linarith

theorem orbitalProduct_ge_one (n : ℕ) (hn : n ≥ 1) (t : ℕ) :
    1 ≤ orbitalProduct n t := by
  rw [orbitalProduct_eq_one_plus_R n hn t]
  have := R_ratio_nonneg n t hn
  linarith

/-! ## §4. The (rational) step potential. -/

/-- Rational step potential `1/(3m)`. In NEW_MATHEMATICS_LANGUAGE.md §4 this
    appears as the real `Φ(m) = log(1 + 1/(3m))`; here we work with the
    rational lower-order term. -/
def stepPotentialQ (m : ℕ) : ℚ := 1 / (3 * (m : ℚ))

theorem stepPotentialQ_pos {m : ℕ} (hm : m ≥ 1) : 0 < stepPotentialQ m := by
  unfold stepPotentialQ
  have : (m : ℚ) ≥ 1 := by exact_mod_cast hm
  positivity

theorem stepPotentialQ_eq (m : ℕ) (hm : m ≥ 1) :
    1 + stepPotentialQ m = 1 + 1 / (3 * (m : ℚ)) := by rfl

/-! ## §5. The Universal Moment Bound (UMB) — Conjecture C.

Statement: M_n(1) is uniformly bounded by some C₁ ∈ ℚ.
For Collatz to follow via Janik's `seq_eq_one_of_pow_bound` chain,
we want C₁ < 3·log(4/3) ≈ 0.864.

Empirically (iter 419): the unique champion n=993 attains M_n(1) ≈ 0.69. -/

/-- The Universal Moment Bound, parameterized by a rational constant C₁. -/
def UniversalMomentBound (C₁ : ℚ) : Prop :=
  ∀ n t : ℕ, n ≥ 1 → M_n n t 1 ≤ C₁

/-- C.A — the small-value visit count conjecture (Erdős–Selfridge style):
    each orbit visits the odd integers ≤ N at most κ·log(N) times. -/
def VisitCountBound (κ : ℚ) : Prop :=
  ∀ n N : ℕ, n ≥ 1 → N ≥ 2 →
    ((Finset.range (nu3 n (1000 * N))).filter
        (fun i => collatzSeq n i ≤ N ∧ collatzSeq n i % 2 = 1)).card
      ≤ κ.num.toNat * (Nat.log 2 N + 1)

/-! ## §6. Bernoulli inequality and the new lower bound `R ≥ Σ_n / 3`.

Crucial point: existing `CorrectionRatio.lean` had an `upper` bound on R in
terms of Σ_n (`three_R_le_Sigma_times`, partly sorry). Here we prove the
matching `lower` bound using Bernoulli on the product identity, giving
together a two-sided bracket on R in terms of Σ_n. -/

/-- Bernoulli's inequality for finite products of `(1 + f)` over non-negative `f`:
    `1 + Σ f ≤ Π (1 + f)`. Proved by induction on the index set. -/
lemma one_add_sum_le_prod_one_add {α : Type*} [DecidableEq α]
    (s : Finset α) (f : α → ℚ)
    (hf : ∀ i ∈ s, 0 ≤ f i) :
    1 + s.sum f ≤ s.prod (fun i => 1 + f i) := by
  induction s using Finset.induction_on with
  | empty => simp
  | @insert a t hni ih =>
    rw [Finset.sum_insert hni, Finset.prod_insert hni]
    have ha : 0 ≤ f a := hf a (Finset.mem_insert_self a t)
    have hrest : ∀ i ∈ t, 0 ≤ f i := fun i hi => hf i (Finset.mem_insert_of_mem hi)
    have hih := ih hrest
    have hsum_nn : 0 ≤ t.sum f := Finset.sum_nonneg hrest
    have hprod_ge1 : 1 ≤ t.prod (fun i => 1 + f i) := by linarith
    nlinarith [hih, ha, hsum_nn, hprod_ge1]

/-- Specialized to the orbital product: applying Bernoulli to the
    odd-step indicator function yields a rational lower bound on `1 + R`. -/
theorem one_plus_Sigma_div_three_le_orbitalProduct (n : ℕ) (hn : n ≥ 1) (t : ℕ) :
    1 + Sigma_n n t / 3 ≤ orbitalProduct n t := by
  -- Rewrite both sides as sum/prod of the same per-step `g i`.
  -- g i := if odd then 1/(3·m_i) else 0; then `1 + g i` matches the product factor.
  set g : ℕ → ℚ := fun i => if collatzSeq n i % 2 = 1
                            then 1 / (3 * (collatzSeq n i : ℚ)) else 0 with hg
  have hg_nn : ∀ i ∈ Finset.range t, 0 ≤ g i := by
    intros i _
    simp only [hg]
    split_ifs with h
    · have : collatzSeq n i ≥ 1 := by
        by_contra hlt
        push_neg at hlt; interval_cases (collatzSeq n i); simp at h
      have : (collatzSeq n i : ℚ) ≥ 1 := by exact_mod_cast this
      positivity
    · exact le_refl 0
  -- Sum side: g sums to Sigma_n / 3.
  have hsum : (Finset.range t).sum g = Sigma_n n t / 3 := by
    unfold Sigma_n
    rw [Finset.sum_div]
    apply Finset.sum_congr rfl
    intros i _
    simp only [hg]
    split_ifs with h
    · field_simp
    · simp
  -- Product side: (1+g) equals the orbitalProduct factor.
  have hprod : (Finset.range t).prod (fun i => 1 + g i) = orbitalProduct n t := by
    unfold orbitalProduct
    apply Finset.prod_congr rfl
    intros i _
    simp only [hg]
    split_ifs with h
    · rfl
    · ring
  -- Apply Bernoulli.
  have hbern := one_add_sum_le_prod_one_add (Finset.range t) g hg_nn
  rw [hsum] at hbern
  rw [hprod] at hbern
  exact hbern

/-- **New theorem (iter 420)** — *Rational lower bound on R in terms of Σ_n*.

    The existing iter 415 result `three_R_le_Sigma_times` (with a residual sorry
    at the odd-step inductive case) gives an *upper* bound `R ≤ Σ/(3-Σ)`.
    Here we use Bernoulli on the product identity (iter 416-418) to prove
    the matching *lower* bound:

         Σ_n(n, t) / 3  ≤  R(n, t).

    Combined with the upper bound (when fully proved), this gives a two-sided
    rational bracket on R, formalizing the empirical observation
    `R ≈ Σ_n / 3` (champion 993: 0.253 vs. 0.690/3 = 0.230). -/
theorem R_ratio_ge_Sigma_n_div_three (n t : ℕ) (hn : n ≥ 1) :
    Sigma_n n t / 3 ≤ R_ratio n t := by
  have h1 := one_plus_Sigma_div_three_le_orbitalProduct n hn t
  rw [orbitalProduct_eq_one_plus_R n hn t] at h1
  linarith

/-- **Cross-check: rephrase as `M_n n t 1 ≤ 3·R(n,t)`.**
    Empirical: 993 has M_n(1) = 0.69, 3·R = 0.759. ✓
    This means the moment M_n(1) is *always* dominated by 3·R, so UMB-style
    bounds on R yield bounds on M_n(1) and vice-versa (one direction). -/
theorem M_n_one_le_three_R (n t : ℕ) (hn : n ≥ 1) :
    M_n n t 1 ≤ 3 * R_ratio n t := by
  rw [M_n_one_eq_Sigma_n]
  have := R_ratio_ge_Sigma_n_div_three n t hn
  linarith

/-! ## §7. The Universal Moment Bound implies bounded R (rational form).

If UMB holds with C₁ ≤ 3 (a very weak threshold), then R ≤ C₁ asymptotically
along the orbit (because R is non-decreasing in t and bounded by Σ_n bounded —
in the limit). The actual chain `UMB ⟹ Collatz` uses the real-analytic
bound `R ≤ exp(Σ_n/3) - 1`, which requires `Real.log`; we only state
the *rational* converse here. -/

/-- If UMB holds with constant C₁, then `Sigma_n` is uniformly bounded. -/
theorem UMB_bounds_Sigma_n (C₁ : ℚ) (hUMB : UniversalMomentBound C₁)
    (n t : ℕ) (hn : n ≥ 1) : Sigma_n n t ≤ C₁ := by
  have := hUMB n t hn
  rwa [M_n_one_eq_Sigma_n] at this

/-! ## §8. The Archimedean bridge (Roif obstruction reduction).

The orbital height in Lean-rational form is `orbitalProduct - 1 = R`.
Iter 418's `one_plus_R_at_terminal` is its connection to the Baker linear form:

    orbitalProduct n σ  =  2^ν₂ / (n · 3^ν₃).

Equivalently, the 2-adic counting side `(ν₂, ν₃, n)` and the Archimedean
orbit-arithmetic side `Π (1 + 1/(3 m_i))` are *equal* as rationals.
This is exactly the bridge Roif (2025) identifies as missing in pure
2-adic approaches. -/

/-- **Roif Bridge** — At termination, the orbital product equals the Baker
    linear form (in rational form). Direct corollary of `product_eq_pow_ratio`. -/
theorem roif_bridge (n σ : ℕ) (hn : n ≥ 1) (hterm : collatzSeq n σ = 1) :
    orbitalProduct n σ = ((2 : ℚ) ^ nu2 n σ) / ((n : ℚ) * (3 ^ nu3 n σ)) := by
  unfold orbitalProduct
  exact product_eq_pow_ratio n σ hn hterm

/-! ## §9. Weierstrass-derived upper bound (iter 421, new).

The orbital product satisfies `Π(1+x_i) ≤ 1/(1-Σx_i)` when `Σx_i < 1`.
Applied with `x_i = 1/(3 m_i)`, this gives `1 + R(n,t) ≤ 3/(3 - Σ_n(n,t))`
whenever `Σ_n(n,t) < 3`. We then derive the upper bound

   `3 · R(n, t) ≤ Σ_n(n, t) · (1 + R(n, t))`,

closing the residual sorry of `three_R_le_Sigma_times` in CorrectionRatio.lean
(provable *outside* the original inductive route, via the product identity). -/

/-- Key lemma: if `Σ f < 1` over a finset `s` with non-negative `f`, then
    `Π (1 + f) ≤ 1 / (1 - Σ f)`. Proved by induction on the index set. -/
lemma prod_one_add_le_one_div_one_sub_sum {α : Type*}
    (s : Finset α) (f : α → ℚ)
    (hf : ∀ i ∈ s, 0 ≤ f i) (hsum : s.sum f < 1) :
    s.prod (fun i => 1 + f i) ≤ 1 / (1 - s.sum f) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | @insert a t hni ih =>
    have ha : 0 ≤ f a := hf a (Finset.mem_insert_self a t)
    have hrest : ∀ i ∈ t, 0 ≤ f i := fun i hi => hf i (Finset.mem_insert_of_mem hi)
    rw [Finset.sum_insert hni] at hsum
    have hSt : t.sum f < 1 := by
      have : 0 ≤ f a := ha
      linarith [Finset.sum_nonneg hrest]
    have hSt_le_Sins : t.sum f ≤ (insert a t).sum f := by
      rw [Finset.sum_insert hni]; linarith
    have hih : t.prod (fun i => 1 + f i) ≤ 1 / (1 - t.sum f) := ih hrest hSt
    rw [Finset.prod_insert hni, Finset.sum_insert hni]
    set S := t.sum f with hS_def
    set P := t.prod (fun i => 1 + f i) with hP_def
    have hSt_pos : 0 < 1 - S := by linarith
    have hSt_ax_pos : 0 < 1 - S - f a := by linarith
    have hP_nn : 0 ≤ P := by
      apply Finset.prod_nonneg
      intros j hj
      linarith [hrest j hj]
    have h_oneplus_nn : 0 ≤ 1 + f a := by linarith
    -- Π_new = (1+f a) * P ≤ (1+f a) / (1 - S) ≤ 1 / (1 - S - f a).
    have step1 : (1 + f a) * P ≤ (1 + f a) * (1 / (1 - S)) := by
      have := mul_le_mul_of_nonneg_left hih h_oneplus_nn
      exact this
    have hS_nn : 0 ≤ S := Finset.sum_nonneg hrest
    have step2 : (1 + f a) * (1 / (1 - S)) ≤ 1 / (1 - S - f a) := by
      rw [show (1 + f a) * (1 / (1 - S)) = (1 + f a) / (1 - S) from by ring]
      rw [div_le_div_iff₀ hSt_pos hSt_ax_pos]
      -- Goal: (1 + f a) * (1 - S - f a) ≤ 1 * (1 - S)
      -- Expand LHS: 1 - S - f a + f a - f a · S - (f a)^2 = 1 - S - f a · S - (f a)^2.
      -- So need: -(f a · S) - (f a)^2 ≤ 0, i.e., f a · (S + f a) ≥ 0.
      nlinarith [ha, hS_nn, mul_nonneg ha hS_nn, mul_self_nonneg (f a)]
    calc (1 + f a) * P ≤ (1 + f a) * (1 / (1 - S)) := step1
      _ ≤ 1 / (1 - S - f a) := step2
      _ = 1 / (1 - (f a + S)) := by ring_nf

/-- Specialized: an upper bound on the orbital product in terms of `Σ_n`. -/
theorem orbitalProduct_le_one_div_one_sub_Sigma_div_three
    (n t : ℕ) (hn : n ≥ 1) (hSig : Sigma_n n t < 3) :
    orbitalProduct n t ≤ 3 / (3 - Sigma_n n t) := by
  set g : ℕ → ℚ := fun i => if collatzSeq n i % 2 = 1
                            then 1 / (3 * (collatzSeq n i : ℚ)) else 0 with hg
  have hg_nn : ∀ i ∈ Finset.range t, 0 ≤ g i := by
    intros i _
    simp only [hg]
    split_ifs with h
    · have hcur1 : collatzSeq n i ≥ 1 := by
        by_contra hlt
        push_neg at hlt; interval_cases (collatzSeq n i); simp at h
      have : (collatzSeq n i : ℚ) ≥ 1 := by exact_mod_cast hcur1
      positivity
    · exact le_refl 0
  have hsum_g : (Finset.range t).sum g = Sigma_n n t / 3 := by
    unfold Sigma_n
    rw [Finset.sum_div]
    apply Finset.sum_congr rfl
    intros i _
    simp only [hg]
    split_ifs with h
    · field_simp
    · simp
  have hprod_g : (Finset.range t).prod (fun i => 1 + g i) = orbitalProduct n t := by
    unfold orbitalProduct
    apply Finset.prod_congr rfl
    intros i _
    simp only [hg]
    split_ifs with h
    · rfl
    · ring
  have hSlt : (Finset.range t).sum g < 1 := by rw [hsum_g]; linarith
  have key := prod_one_add_le_one_div_one_sub_sum (Finset.range t) g hg_nn hSlt
  rw [hsum_g, hprod_g] at key
  -- key : orbitalProduct n t ≤ 1 / (1 - Sigma_n n t / 3)
  have h3pos : (0 : ℚ) < 3 := by norm_num
  have hden_pos : 0 < 3 - Sigma_n n t := by linarith
  have hrhs_eq : (1 : ℚ) / (1 - Sigma_n n t / 3) = 3 / (3 - Sigma_n n t) := by
    rw [show (1 - Sigma_n n t / 3 : ℚ) = (3 - Sigma_n n t) / 3 by ring]
    rw [one_div, inv_div]
  rw [hrhs_eq] at key
  exact key

/-- **Iter 421 main new theorem** — `three_R_le_Sigma_times` proved unconditionally
    (no `sorry`), via the Weierstrass route on the product identity.

    Statement: `3 · R(n, t) ≤ Σ_n(n, t) · (1 + R(n, t))` for all `n ≥ 1`, all `t`.
    Equivalently: `R(n, t) ≤ Σ_n(n, t) / (3 - Σ_n(n, t))` when `Σ_n < 3`. -/
theorem three_R_le_Sigma_times_via_orbital (n t : ℕ) (hn : n ≥ 1) :
    3 * R_ratio n t ≤ Sigma_n n t * (1 + R_ratio n t) := by
  by_cases hSig : Sigma_n n t < 3
  · -- Main case: use the orbital upper bound.
    have hOP := orbitalProduct_le_one_div_one_sub_Sigma_div_three n t hn hSig
    rw [orbitalProduct_eq_one_plus_R n hn t] at hOP
    -- hOP : 1 + R_ratio n t ≤ 3 / (3 - Sigma_n n t)
    have hRnn : 0 ≤ R_ratio n t := R_ratio_nonneg n t hn
    have hSig_nn : 0 ≤ Sigma_n n t := Sigma_n_nonneg n t
    have hden_pos : 0 < 3 - Sigma_n n t := by linarith
    -- Multiply both sides by (3 - Σ): (1+R)(3-Σ) ≤ 3.
    have key : (1 + R_ratio n t) * (3 - Sigma_n n t) ≤ 3 := by
      have := mul_le_mul_of_nonneg_right hOP (le_of_lt hden_pos)
      rw [div_mul_cancel₀] at this
      · exact this
      · exact ne_of_gt hden_pos
    -- Expand: 3 + 3R - Σ - RΣ ≤ 3 ⟹ 3R ≤ Σ + RΣ = Σ(1+R).
    nlinarith [key]
  · -- Trivial case: Σ ≥ 3, so Σ(1+R) ≥ 3(1+R) ≥ 3R.
    push_neg at hSig
    have hRnn : 0 ≤ R_ratio n t := R_ratio_nonneg n t hn
    nlinarith [hRnn, hSig]

/-- **Iter 421 two-sided rational bracket on R**.

    `Σ_n/3 ≤ R ≤ Σ_n/(3 - Σ_n)` when `Σ_n < 3`.

    Lower bound from `R_ratio_ge_Sigma_n_div_three` (Bernoulli on product).
    Upper bound from `three_R_le_Sigma_times_via_orbital` (Weierstrass on product).

    For champion 993: `0.230 ≤ 0.253 ≤ 0.300`. Bracket width 0.07. -/
theorem R_ratio_bracket (n t : ℕ) (hn : n ≥ 1) (hSig : Sigma_n n t < 3) :
    Sigma_n n t / 3 ≤ R_ratio n t ∧ R_ratio n t ≤ Sigma_n n t / (3 - Sigma_n n t) := by
  refine ⟨R_ratio_ge_Sigma_n_div_three n t hn, ?_⟩
  have h := three_R_le_Sigma_times_via_orbital n t hn
  have hSig_nn : 0 ≤ Sigma_n n t := Sigma_n_nonneg n t
  have hden_pos : 0 < 3 - Sigma_n n t := by linarith
  -- 3R ≤ Σ(1+R) = Σ + ΣR ⟹ R(3-Σ) ≤ Σ ⟹ R ≤ Σ/(3-Σ).
  rw [le_div_iff₀ hden_pos]
  nlinarith [h]

/-! ## §10. Implications for UMB → bounded R (rational, no real-logs needed).

If UMB holds with `C₁ < 3`, then we get `R ≤ C₁ / (3 - C₁)` uniformly.
For Collatz to follow via Janik's `seq_eq_one_of_pow_bound` we want `R < 1/3`,
which requires `C₁ < 3/4 = 0.75`. Empirically `C₁ ≈ 0.69 < 0.75`. ✓ -/

/-- If UMB holds with C₁ < 3, then R is uniformly bounded by C₁/(3-C₁). -/
theorem UMB_bounds_R_ratio (C₁ : ℚ) (hC₁ : C₁ < 3) (hC₁_nn : 0 ≤ C₁)
    (hUMB : UniversalMomentBound C₁)
    (n t : ℕ) (hn : n ≥ 1) :
    R_ratio n t ≤ C₁ / (3 - C₁) := by
  have hSig_le : Sigma_n n t ≤ C₁ := UMB_bounds_Sigma_n C₁ hUMB n t hn
  have hSig_nn : 0 ≤ Sigma_n n t := Sigma_n_nonneg n t
  have hSig_lt_3 : Sigma_n n t < 3 := lt_of_le_of_lt hSig_le hC₁
  have bracket := R_ratio_bracket n t hn hSig_lt_3
  have hRle : R_ratio n t ≤ Sigma_n n t / (3 - Sigma_n n t) := bracket.2
  -- Σ/(3-Σ) is monotone increasing in Σ on [0, 3), so Σ ≤ C₁ ⟹ Σ/(3-Σ) ≤ C₁/(3-C₁).
  have hC1den_pos : 0 < 3 - C₁ := by linarith
  have hSigden_pos : 0 < 3 - Sigma_n n t := by linarith
  have mono : Sigma_n n t / (3 - Sigma_n n t) ≤ C₁ / (3 - C₁) := by
    rw [div_le_div_iff₀ hSigden_pos hC1den_pos]
    nlinarith [hSig_le, hSig_nn, hC₁_nn]
  linarith

/-- **Iter 421 closure**: explicit threshold for UMB to give R < 1/3.

    If UMB holds with C₁ < 3/4 = 0.75, then R < 1/3 for every orbit prefix.
    Combined with Janik's `seq_eq_one_of_pow_bound`, this implies Collatz.

    Empirical C₁ ≈ 0.69 < 0.75 (champion n=993). -/
theorem UMB_threshold_for_one_third (C₁ : ℚ) (hC₁ : C₁ < 3/4) (hC₁_nn : 0 ≤ C₁)
    (hUMB : UniversalMomentBound C₁)
    (n t : ℕ) (hn : n ≥ 1) :
    R_ratio n t < 1/3 := by
  have h3lt3 : C₁ < 3 := by linarith
  have h := UMB_bounds_R_ratio C₁ h3lt3 hC₁_nn hUMB n t hn
  -- C₁/(3-C₁) < (3/4)/(3 - 3/4) = (3/4)/(9/4) = 1/3.
  have hden_pos : 0 < 3 - C₁ := by linarith
  have : C₁ / (3 - C₁) < 1 / 3 := by
    rw [div_lt_div_iff₀ hden_pos (by norm_num : (0:ℚ) < 3)]
    linarith
  linarith

/-! ## §11. Scale invariance of the orbital height (iter 422).

The orbital height — equivalently `R_ratio` — depends only on the odd part of `n`.
Concretely: doubling `n` shifts the orbit by one even step, leaving `R` invariant.

This explains why the empirical champion list on `[1, 10^6]` consists of
geometric series `993 · 2^k` — all share the orbital height of `993`. -/

/-- For any `n ≥ 1`, `collatzSeq (2n) (t+1) = collatzSeq n t`. -/
theorem collatzSeq_two_mul (n : ℕ) (hn : n ≥ 1) (t : ℕ) :
    collatzSeq (2 * n) (t + 1) = collatzSeq n t := by
  -- T (2n) = n since 2n is even.
  have h2n_even : (2 * n) % 2 = 0 := by omega
  have hT : T (2 * n) = n := by
    rw [T_of_even (2 * n) h2n_even]; omega
  induction t with
  | zero =>
    show collatzSeq (2 * n) 1 = collatzSeq n 0
    unfold collatzSeq
    simp [Function.iterate_zero_apply, hT]
  | succ t ih =>
    show collatzSeq (2 * n) (t + 2) = collatzSeq n (t + 1)
    rw [collatzSeq_succ (2 * n) (t + 1), ih, ← collatzSeq_succ n t]

/-- `R_ratio (2n) (t+1) = R_ratio n t`. The doubled orbit absorbs the leading
    even step but leaves the rational correction ratio identical. -/
theorem R_ratio_two_mul (n : ℕ) (hn : n ≥ 1) (t : ℕ) :
    R_ratio (2 * n) (t + 1) = R_ratio n t := by
  -- The leading even step preserves R, then orbits agree pointwise.
  -- R(2n, 0) = 0, R(n, 0) = 0, so they agree at t = 0.
  -- For t ≥ 1, use that collatzSeq aligns and step lemmas commute.
  -- Direct from definition unfolds the issue: nu2(2n,t+1) and nu3(2n,t+1)
  -- equal nu2(n,t)+1 and nu3(n,t) respectively.
  induction t with
  | zero =>
    -- Base: R(2n, 1) = R(2n, 0) = 0 (one even step), R(n, 0) = 0.
    have h2n_even : (2 * n) % 2 = 0 := by omega
    have hc0 : collatzSeq (2 * n) 0 = 2 * n := by unfold collatzSeq; rfl
    have hcseq_even : collatzSeq (2 * n) 0 % 2 = 0 := by rw [hc0]; exact h2n_even
    have h2n_ge1 : 2 * n ≥ 1 := by omega
    rw [R_ratio_step_even (2 * n) 0 h2n_ge1 hcseq_even, R_ratio_zero (2 * n) h2n_ge1,
        R_ratio_zero n hn]
  | succ t ih =>
    -- R(2n, t+2) — depends on parity of collatzSeq(2n, t+1) = collatzSeq(n, t).
    -- By step lemmas, R(2n, t+2) equals R(2n, t+1) (even) or (1+R)*(1+1/(3cur))-1 (odd).
    -- Same for R(n, t+1) in terms of R(n, t). Match via ih.
    have hcs := collatzSeq_two_mul n hn t  -- collatzSeq(2n,t+1) = collatzSeq(n,t)
    by_cases hpar : collatzSeq n t % 2 = 0
    · -- even step at collatzSeq(n,t); same at collatzSeq(2n,t+1).
      have hp2n : collatzSeq (2 * n) (t + 1) % 2 = 0 := by rw [hcs]; exact hpar
      have h2n_ge1 : 2 * n ≥ 1 := by omega
      rw [R_ratio_step_even (2 * n) (t + 1) h2n_ge1 hp2n,
          R_ratio_step_even n t hn hpar, ih]
    · -- odd step at collatzSeq(n,t); same at collatzSeq(2n,t+1).
      have hpodd : collatzSeq n t % 2 = 1 := by
        have := Nat.mod_lt (collatzSeq n t) (by norm_num : (0:ℕ) < 2); omega
      have hp2n : collatzSeq (2 * n) (t + 1) % 2 = 1 := by rw [hcs]; exact hpodd
      have h2n_ge1 : 2 * n ≥ 1 := by omega
      have h1 := R_ratio_step_odd (2 * n) (t + 1) h2n_ge1 hp2n
      have h2 := R_ratio_step_odd n t hn hpodd
      -- h1 : 1 + R_ratio (2n) (t+2) = (1 + R_ratio (2n) (t+1)) * (1 + 1/(3·collatzSeq(2n,t+1)))
      -- h2 : 1 + R_ratio n (t+1) = (1 + R_ratio n t) * (1 + 1/(3·collatzSeq n t))
      -- rewrite the first factor using ih, the second using hcs, then equate.
      rw [show R_ratio (2 * n) (t + 1) = R_ratio n t from ih] at h1
      rw [show ((collatzSeq (2 * n) (t + 1) : ℚ)) = (collatzSeq n t : ℚ) from by
            exact_mod_cast hcs] at h1
      linarith [h1, h2]

/-- **Iter 422 scale invariance** — orbital product is invariant under `n ↦ 2n`.

    `orbitalProduct (2n) (t+1) = orbitalProduct n t`.

    Empirical consequence: top champions on `[1, 10^6]` are exactly the
    geometric series `993, 1986, 3972, ..., 508416 = 993 · 2^9`. -/
theorem orbitalProduct_two_mul (n : ℕ) (hn : n ≥ 1) (t : ℕ) :
    orbitalProduct (2 * n) (t + 1) = orbitalProduct n t := by
  have h2n_ge1 : 2 * n ≥ 1 := by omega
  rw [orbitalProduct_eq_one_plus_R (2 * n) h2n_ge1 (t + 1),
      orbitalProduct_eq_one_plus_R n hn t, R_ratio_two_mul n hn t]

/-! ## §12. The Multiplicative Collatz Identity (iter 424).

For any `n ≥ 1` whose orbit reaches `1` at step `σ`:

    2^ν₂ · ∏_{m ∈ OddOrb(n)} m  =  n · ∏_{m ∈ OddOrb(n)} (3 m + 1).

The cleanest *integer* form of the orbital identity, derived from the
rational `product_eq_pow_ratio` (iter 417). p-adic conservation laws follow:

    For every prime p ≠ 2, 3:  Σ_i ν_p(m_i) = ν_p(n) + Σ_i ν_p(3 m_i + 1).

Since `gcd(m_i, 3 m_i + 1) = 1`, the two sums on the right share no primes.
See `/RESEARCH_NOTE_424.md` §1. -/

/-- Product of odd-step orbit values. -/
def oddProduct (n t : ℕ) : ℚ :=
  (Finset.range t).prod
    (fun i => if collatzSeq n i % 2 = 1 then (collatzSeq n i : ℚ) else 1)

/-- Product of `3 m_i + 1` over odd-step values. -/
def liftProduct (n t : ℕ) : ℚ :=
  (Finset.range t).prod
    (fun i => if collatzSeq n i % 2 = 1 then (3 * (collatzSeq n i : ℚ) + 1) else 1)

/-- The Multiplicative Collatz Identity, **rational form, terminating orbit**.

    `2^ν₂ · oddProduct n σ = n · liftProduct n σ`.

    Statement of iter 424; proved below as `multiplicativeCollatzIdentity_holds`. -/
def MultiplicativeCollatzIdentity (n σ : ℕ) : Prop :=
  (n ≥ 1) → (collatzSeq n σ = 1) →
    (2 : ℚ) ^ nu2 n σ * oddProduct n σ = (n : ℚ) * liftProduct n σ

/-- An odd orbit value is nonzero, hence positive as a rational. -/
theorem collatzSeq_pos_of_odd {n i : ℕ} (h : collatzSeq n i % 2 = 1) :
    0 < (collatzSeq n i : ℚ) := by
  have hne : collatzSeq n i ≠ 0 := by
    intro h0
    rw [h0] at h
    exact absurd h (by norm_num)
  exact_mod_cast Nat.pos_of_ne_zero hne

theorem oddProduct_succ (n t : ℕ) :
    oddProduct n (t + 1)
      = oddProduct n t * (if collatzSeq n t % 2 = 1 then (collatzSeq n t : ℚ) else 1) := by
  unfold oddProduct; exact Finset.prod_range_succ _ _

theorem liftProduct_succ (n t : ℕ) :
    liftProduct n (t + 1)
      = liftProduct n t
        * (if collatzSeq n t % 2 = 1 then (3 * (collatzSeq n t : ℚ) + 1) else 1) := by
  unfold liftProduct; exact Finset.prod_range_succ _ _

theorem orbitalProduct_succ (n t : ℕ) :
    orbitalProduct n (t + 1)
      = orbitalProduct n t
        * (if collatzSeq n t % 2 = 1 then (1 + 1 / (3 * (collatzSeq n t : ℚ))) else 1) := by
  unfold orbitalProduct; exact Finset.prod_range_succ _ _

/-- **Key factorization**: the orbital product is exactly the ratio of the lifted
    product to `3^ν₃` times the odd product:

    `3^ν₃ · oddProduct · orbitalProduct = liftProduct`.

    This is the step that turns the *rational* product identity into an identity
    between *integers*. Proof by induction on the horizon: at an odd step the
    factor `(1 + 1/(3m))` contributes `(3m+1)/(3m)`, whose denominator is exactly
    cancelled by the new `3` from `3^ν₃` and the new `m` from `oddProduct`. -/
theorem orbital_factorization (n t : ℕ) :
    (3 : ℚ) ^ nu3 n t * oddProduct n t * orbitalProduct n t = liftProduct n t := by
  induction t with
  | zero => simp [oddProduct, orbitalProduct, liftProduct, nu3]
  | succ t ih =>
    rw [oddProduct_succ, liftProduct_succ, orbitalProduct_succ]
    by_cases hodd : collatzSeq n t % 2 = 1
    · rw [nu3_succ_of_odd n t hodd, if_pos hodd, if_pos hodd, if_pos hodd]
      have hm : (0 : ℚ) < (collatzSeq n t : ℚ) := collatzSeq_pos_of_odd hodd
      have hm' : (collatzSeq n t : ℚ) ≠ 0 := ne_of_gt hm
      field_simp
      linear_combination (3 : ℚ) * ih
    · have heven : collatzSeq n t % 2 = 0 := by
        have := Nat.mod_lt (collatzSeq n t) (by norm_num : (0:ℕ) < 2); omega
      rw [nu3_succ_of_even n t heven, if_neg hodd, if_neg hodd, if_neg hodd]
      simpa using ih

/-- **The Multiplicative Collatz Identity (iter 424), proved.**

    For any `n ≥ 1` whose orbit reaches 1 at time `σ`,

      `2^ν₂ · ∏_{m odd in orbit} m  =  n · ∏_{m odd in orbit} (3m + 1)`.

    Both sides are positive integers written here as rationals. Obtained by
    combining `orbital_factorization` with the terminal evaluation
    `one_plus_R_at_terminal` of the product identity. -/
theorem multiplicativeCollatzIdentity_holds (n σ : ℕ) :
    MultiplicativeCollatzIdentity n σ := by
  intro hn hterm
  have hn' : (0 : ℚ) < (n : ℚ) := by exact_mod_cast hn
  have h3 : (0 : ℚ) < (3 : ℚ) ^ nu3 n σ := by positivity
  have hterm' : orbitalProduct n σ = (2 : ℚ) ^ nu2 n σ / ((n : ℚ) * 3 ^ nu3 n σ) := by
    rw [orbitalProduct_eq_one_plus_R n hn σ]
    exact one_plus_R_at_terminal n σ hn hterm
  have hfac := orbital_factorization n σ
  rw [hterm'] at hfac
  field_simp at hfac
  linear_combination hfac

end Collatz
