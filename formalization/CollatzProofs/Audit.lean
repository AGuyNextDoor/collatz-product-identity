/-
# Audit — axiom trace of the headline results.

Run `lake env lean CollatzProofs/Audit.lean` and read the output.

Every theorem below must report exactly

    'thm' depends on axioms: [propext, Classical.choice, Quot.sound]

i.e. the three standard Mathlib axioms and nothing else. In particular
`sorryAx` must not appear, and neither must `Lean.ofReduceBool`
(which is what `native_decide` introduces).

This file is the machine-checkable version of the claims made in README.md.
-/
import CollatzProofs.CorrectionRatio
import CollatzProofs.OrbitalCalculus

namespace Collatz

-- §1. The product identity and its Baker form (CorrectionRatio.lean).
#print axioms R_ratio_zero
#print axioms R_ratio_step_even
#print axioms R_ratio_step_odd
#print axioms R_ratio_product
#print axioms one_plus_R_at_terminal
#print axioms product_eq_pow_ratio
#print axioms R_ratio_nonneg
#print axioms Sigma_n_nonneg
#print axioms Sigma_n_mono
#print axioms correction_one_one
#print axioms three_R_le_Sigma_times

-- §2. The orbital calculus (OrbitalCalculus.lean).
#print axioms M_n_zero_eq_nu3
#print axioms M_n_one_eq_Sigma_n
#print axioms orbitalProduct_eq_one_plus_R
#print axioms one_plus_Sigma_div_three_le_orbitalProduct
#print axioms R_ratio_ge_Sigma_n_div_three
#print axioms orbitalProduct_le_one_div_one_sub_Sigma_div_three
#print axioms three_R_le_Sigma_times_via_orbital
#print axioms R_ratio_bracket
#print axioms UMB_bounds_R_ratio
#print axioms UMB_threshold_for_one_third
#print axioms R_ratio_two_mul

-- §3. The Multiplicative Collatz Identity (OrbitalCalculus.lean §12).
#print axioms orbital_factorization
#print axioms multiplicativeCollatzIdentity_holds

end Collatz
