/-
Proving irrationality of log_2(3) standalone in our project.

This is a foundational fact in Janik's repo (Baker.lean:54)
but we provide our own machine-checked proof.

This is the simplest "non-trivial" property of log_2 vs log_3 that any
Collatz proof attempting to use rationality arguments will need.
-/
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Base
import Mathlib.Tactic

open Real

namespace Collatz

/-- 2 and 3 are multiplicatively independent: 2^m = 3^n implies m = 0 ∧ n = 0. -/
theorem multIndep_two_three (m n : ℕ) (h : 2 ^ m = 3 ^ n) : m = 0 ∧ n = 0 := by
  by_cases hm : m = 0
  · refine ⟨hm, ?_⟩
    subst hm
    simp at h
    by_contra hn
    have h3 : 3 ^ n ≥ 3 := le_self_pow₀ (by norm_num : 3 ≥ 1) hn
    omega
  · exfalso
    have h2_dvd : 2 ∣ 2 ^ m := dvd_pow_self 2 hm
    rw [h] at h2_dvd
    have : 2 ∣ 3 := Nat.Prime.dvd_of_dvd_pow Nat.prime_two h2_dvd
    omega

/-- log_2(3) is irrational. -/
theorem irrational_logb_two_three : Irrational (logb 2 3) := by
  rw [irrational_iff_ne_rational]
  intro a b hb hab
  have hlog2_pos : Real.log 2 > 0 := Real.log_pos (by norm_num)
  have hlog3_pos : Real.log 3 > 0 := Real.log_pos (by norm_num)
  have hlog2_ne : Real.log 2 ≠ 0 := ne_of_gt hlog2_pos
  have hb_cast : (b : ℝ) ≠ 0 := Int.cast_ne_zero.mpr hb
  have hcross : (a : ℝ) * Real.log 2 = (b : ℝ) * Real.log 3 := by
    unfold logb at hab
    have := (div_eq_div_iff hlog2_ne hb_cast).mp hab
    linarith
  have habs : |(a : ℝ)| * Real.log 2 = |(b : ℝ)| * Real.log 3 := by
    have := congr_arg abs hcross
    rwa [abs_mul, abs_mul, abs_of_pos hlog2_pos, abs_of_pos hlog3_pos] at this
  have ha_abs : (a.natAbs : ℝ) = |(a : ℝ)| := by
    rw [Nat.cast_natAbs, Int.cast_abs]
  have hb_abs : (b.natAbs : ℝ) = |(b : ℝ)| := by
    rw [Nat.cast_natAbs, Int.cast_abs]
  have hnat_cross : (a.natAbs : ℝ) * Real.log 2 = (b.natAbs : ℝ) * Real.log 3 := by
    rw [ha_abs, hb_abs]; exact habs
  have hlog_eq : Real.log ((2 : ℝ) ^ a.natAbs) = Real.log ((3 : ℝ) ^ b.natAbs) := by
    rw [Real.log_pow, Real.log_pow]; linarith
  have hpow_eq : (2 : ℝ) ^ a.natAbs = (3 : ℝ) ^ b.natAbs :=
    Real.log_injOn_pos (Set.mem_Ioi.mpr (by positivity)) (Set.mem_Ioi.mpr (by positivity)) hlog_eq
  have hpow_nat : (2 : ℕ) ^ a.natAbs = (3 : ℕ) ^ b.natAbs := by
    have : ((2 : ℕ) ^ a.natAbs : ℝ) = ((3 : ℕ) ^ b.natAbs : ℝ) := by
      push_cast; exact hpow_eq
    exact_mod_cast this
  have ⟨ha0, hb0⟩ := multIndep_two_three _ _ hpow_nat
  have ha_zero : a = 0 := Int.natAbs_eq_zero.mp ha0
  have hb_zero : b.natAbs = 0 := hb0
  have hb_int_zero : b = 0 := Int.natAbs_eq_zero.mp hb_zero
  exact hb hb_int_zero

end Collatz
