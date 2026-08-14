# Collatz Product Identity

An exact product identity for the Collatz/Syracuse correction ratio, formalized in Lean 4 without `sorry`.

## Main result

For every `n ≥ 1` and every `t ≥ 0`:

$$1 + R(n, t) \;=\; \prod_{\substack{0 \le i < t \\ \mathrm{collatzSeq}(n,i)\ \text{odd}}} \!\!\left(1 + \frac{1}{3 \cdot \mathrm{collatzSeq}(n,i)}\right)$$

where `R(n, t) := correction(n, t) / (n · 3^{ν₃(n, t)})` and `correction` is the integer
error term in the classical closed form of the Collatz iteration,

$$T^t(n)\cdot 2^{\nu_2(n,t)} \;=\; n\cdot 3^{\nu_3(n,t)} + \mathrm{correction}(n,t),$$

which goes back to the parity-vector analysis of Terras (1976) and Everett (1977).

When the orbit reaches 1 at time σ, the product equals the canonical Diophantine ratio:

$$1 + R(n, \sigma) \;=\; \frac{2^{\nu_2(\sigma)}}{n \cdot 3^{\nu_3(\sigma)}}$$

This connects orbit structure (a multiplicative product over odd-step values) to a
**linear form in logarithms** — the domain of Baker's theorem and Mignotte's effective bounds.

### On novelty

The derivation is an elementary telescoping of the classical closed form. **We claim no
priority for the identity itself.** We have not located it in this exact shape in the
literature, but the argument is short enough that it may well be known in an equivalent
form; pointers are welcome. What this repository does claim is the machine-checked
formalization, the axiom trace below, and the `Σ_n` bracket of `OrbitalCalculus.lean`.

## Lean formalization

The Lean project lives in `formalization/`. Build it with:

```
cd formalization
lake exe cache get     # fetch prebuilt Mathlib oleans
lake build
```

(Lean 4.29.1 + Mathlib v4.29.1.) The build reports **no `sorry` warning** for any module it
builds.

### Axiom trace

Absence of `sorry` in the source is necessary but not sufficient.
`formalization/CollatzProofs/Audit.lean` runs `#print axioms` on every headline result:

```
$ cd formalization && lake env lean CollatzProofs/Audit.lean
'Collatz.R_ratio_product' depends on axioms: [propext, Classical.choice, Quot.sound]
'Collatz.product_eq_pow_ratio' depends on axioms: [propext, Classical.choice, Quot.sound]
... (22 theorems, all identical)
```

All 22 depend on exactly the three standard Mathlib axioms. **`sorryAx` never appears**,
and neither does `Lean.ofReduceBool` — so no result below is obtained via `native_decide`.

### `CorrectionRatio.lean` — the product identity (no `sorry`)

| Theorem | Statement |
|---|---|
| `R_ratio_zero` | `R(n, 0) = 0` |
| `R_ratio_step_even` | Even step preserves R |
| `R_ratio_step_odd` | `1 + R(t+1) = (1 + R(t)) * (1 + 1/(3m))` |
| `R_ratio_product` | Full product identity over `Finset.range t` |
| `one_plus_R_at_terminal` | `1 + R(σ) = 2^ν₂ / (n · 3^ν₃)` when orbit terminates |
| `product_eq_pow_ratio` | Triple identity (product ↔ Baker form) |
| `R_ratio_nonneg` | R ≥ 0 always |
| `Sigma_n_nonneg` / `Sigma_n_mono` | Harmonic sum properties |
| `three_R_le_Sigma_times` | `3R ≤ Σ_n (1 + R)` |
| `collatzSeq_succ`, `nu2_succ_*`, `nu3_succ_*`, `T_of_even`, `T_of_odd` | Step helpers |

### `OrbitalCalculus.lean` — the orbital bracket (no `sorry`)

| Theorem | Statement |
|---|---|
| `R_ratio_ge_Sigma_n_div_three` | `R ≥ Σ_n / 3` (Bernoulli side) |
| `orbitalProduct_le_one_div_one_sub_Sigma_div_three` | Weierstrass upper bound |
| `R_ratio_bracket` | `Σ_n/3 ≤ R ≤ Σ_n/(3 − Σ_n)` when `Σ_n < 3` |
| `M_n_zero_eq_nu3`, `M_n_one_eq_Sigma_n` | Orbital zeta function special values |
| `UMB_bounds_R_ratio`, `UMB_threshold_for_one_third` | Consequences of a universal moment bound |
| `R_ratio_two_mul`, `orbitalProduct_two_mul` | Invariance under `n ↦ 2n` |
| `orbital_factorization` | `3^ν₃ · oddProduct · orbitalProduct = liftProduct` |
| `multiplicativeCollatzIdentity_holds` | `2^ν₂ · ∏m = n · ∏(3m+1)` at termination |

### The Multiplicative Collatz Identity

`orbital_factorization` is the step that converts the *rational* product identity into an
identity between *integers*: at an odd step the factor `(1 + 1/(3m))` contributes
`(3m+1)/(3m)`, whose denominator is exactly cancelled by the new `3` from `3^ν₃` and the new
`m` from the odd product. Combined with the terminal evaluation, this gives, for every `n ≥ 1`
whose orbit reaches 1 at time σ:

$$2^{\nu_2} \cdot \!\!\prod_{m \in \mathrm{OddOrb}(n)}\!\! m \;=\; n \cdot \!\!\prod_{m \in \mathrm{OddOrb}(n)}\!\! (3m + 1)$$

For `n = 7` (orbit `{7, 11, 17, 13, 5}`, ν₂ = 11): both sides equal `174 254 080`.

## Scope and caveats

Please read this section before citing anything here.

- **`Exploratory.lean` is the only module containing a `sorry`** — one unproved sketch of a
  conditional boundedness statement. Nothing imports it and no result above depends on it.
  It is deliberately quarantined so that the rest of the development can be audited cleanly.
- **The finite-range verifications are not kernel-checked.** `VerifiedRange*.lean`,
  `Blocks/*.lean`, `CompositionalProof*.lean` and `SymbolicResidueDescent.lean` discharge
  their goals with `native_decide`, which trusts the Lean compiler and evaluator rather than
  only the kernel. They are *not* imported by the main library and must be built explicitly
  (e.g. `lake build CollatzProofs.VerifiedRange10M`). Treat them as computational evidence,
  not as kernel-verified theorems.
- **Conjecture 419.1 is a conjecture**, supported by an exhaustive search on `[1, 10⁷]`.
  It is not proved here, and this repository does not claim any conditional resolution of
  Collatz on its basis.

## Conjecture 419.1

Empirically tested on [1, 10⁷]:

- **n = 993** is the unique champion for both R and Σ_n.
- `Σ_993 = 0.6898634584…` (exact rational, ~58-digit numerator/denominator).
- Zero exceedances.

The orbit of 993 visits the small odd primes `{5, 7, 11, 13, 17}` plus `{37, 43, 49, 65, …}`
— 32 distinct odd values in total. This near-saturation of small primes is the empirical
explanation for its maximum.

Reproduce with `python3 tests/test_sigma_search_10M.py`; check the identity itself with
`python3 tests/test_product_identity.py`.

## Status of Collatz at time of writing (2026)

| Component | Status |
|---|---|
| No nontrivial *circuit* (1-cycle) | ✅ Steiner (1977) |
| No nontrivial *high cycle* | ✅ [Knight, *Discrete Mathematics* 349(3):114812, 2026](https://doi.org/10.1016/j.disc.2025.114812) |
| (NoDivergence) No orbit diverges to ∞ | ❌ Open — Tao (2019) gives logarithmic density 1 |

The global Collatz conjecture **remains open**, consistent with its status since 1937.

## Repository layout

```
formalization/                Lean 4 + Mathlib project (build root)
  CollatzProofs.lean            Root module: imports the kernel-checked core only
  CollatzProofs/
    Basic.lean                    T, T₂, basic theorems
    Identity.lean                 Classical closed form, ν₂/ν₃
    CorrectionRatio.lean          *** Product identity ***
    OrbitalCalculus.lean          *** Orbital bracket, moments, UMB ***
    Audit.lean                    #print axioms on every headline result
    Exploratory.lean              THE ONLY FILE WITH `sorry`
    IrrationalLog.lean            multIndep_two_three
    SpectralIterated.lean         Iterated spectral-gap reduction
    RigidityFromGap.lean          Furstenberg-style partition rigidity
    ConditionalReductions.lean    Abstract reductions
    VerifiedRange*.lean           native_decide ranges (NOT kernel-checked)
    Blocks/                       99 native_decide blocks (NOT kernel-checked)

arxiv/                        LaTeX source + compiled PDF
tests/                        Python numerical verification
iterations/                   Research journal (iter 1-427), working notes
```

Note: `iterations/` and the `*_ATTEMPT_*.md` / `ATTEMPTED_PROOF.md` files are an unfiltered
research journal. They record dead ends and speculative material alongside the results, and
their claims are **not** to be read as part of the verified contribution above.

## AI disclosure

This work was produced with substantial assistance from a large language model (Anthropic's
Claude), which derived the identity, wrote the Lean tactic scripts and the numerical tests.
The author reviewed the output and takes responsibility for it. The Lean proofs are
machine-checked, which is the point: they do not require trusting either the model or the
author, only Lean's kernel and Mathlib.

## Citation

```bibtex
@misc{collatz-product-identity-2026,
  author       = {AGuyNextDoor},
  title        = {A product identity for the Collatz correction ratio,
                  formalized in Lean 4},
  year         = {2026},
  howpublished = {\url{https://github.com/AGuyNextDoor/collatz-product-identity}},
}
```

## References

- Terras, R. (1976). *A stopping time problem on the positive integers*. Acta Arith. 30, 241–252.
- Everett, C. J. (1977). *Iteration of the number-theoretic function f(2n)=n, f(2n+1)=3n+2*. Adv. Math. 25(1), 42–45.
- Steiner, R. P. (1977). *A theorem on the Syracuse problem*. Proc. 7th Manitoba Conf. Numer. Math., 553–559.
- Lagarias, J. C. (1985). *The 3x+1 problem and its generalizations*. Amer. Math. Monthly.
- Knight, K. (2026). *Collatz high cycles do not exist*. Discrete Mathematics 349(3), 114812. DOI: 10.1016/j.disc.2025.114812.
- Tao, T. (2019). *Almost all orbits of the Collatz map attain almost bounded values*. arXiv:1909.03562.
- Baker, A. (1966). *Linear forms in the logarithms of algebraic numbers*. Mathematika 13, 204–216.
- Laurent, M., Mignotte, M., Nesterenko, Y. (1995). *Formes linéaires en deux logarithmes*. J. Number Theory.

## License

MIT.
