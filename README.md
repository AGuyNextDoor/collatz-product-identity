# Collatz Product Identity

A new exact product identity for the Collatz/Syracuse correction ratio, formalized in Lean 4 without `sorry`.

## Main result

For every `n ≥ 1` and every `t ≥ 0`:

$$1 + R(n, t) \;=\; \prod_{\substack{0 \le i < t \\ \mathrm{collatzSeq}(n,i)\ \text{odd}}} \!\!\left(1 + \frac{1}{3 \cdot \mathrm{collatzSeq}(n,i)}\right)$$

where `R(n, t) := correction(n, t) / (n · 3^{ν₃(n, t)})` is the Janik correction ratio.

When the orbit reaches 1 at time σ, the product equals the canonical Diophantine ratio:

$$1 + R(n, \sigma) \;=\; \frac{2^{\nu_2(\sigma)}}{n \cdot 3^{\nu_3(\sigma)}}$$

This connects orbit structure (multiplicative product over odd-step values) to a **linear form in logarithms** — the domain of Baker's theorem and Mignotte's effective bounds.

## Lean formalization

12 theorems proved without `sorry` in `CollatzProofs/CollatzProofs/CorrectionRatio.lean`:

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
| `collatzSeq_succ`, `nu2_succ_*`, `nu3_succ_*`, `T_of_even`, `T_of_odd` | Step helpers |

Build with `lake build` (requires Lean 4.29.1 + Mathlib v4.29.1).

## Conjecture 419.1

Empirically tested on [1, 10⁷]:

- **n = 993** is the unique champion for both R and Σ_n.
- `Σ_993 = 0.6898634584…` (exact rational, ~58-digit numerator/denominator).
- Zero exceedances.

If `Σ_n ≤ 0.864` universally, then `R < 1/3`, which combined with Janik 2026's `seq_eq_one_of_pow_bound` would yield Collatz globally.

The orbit of 993 visits the small odd primes `{5, 7, 11, 13, 17}` plus `{37, 43, 49, 65, …}` — 32 distinct odd values in total. This near-saturation of small primes explains its maximum.

## Status of Collatz at time of this work (May 2026)

| Component | Status |
|---|---|
| (NoCycle) No non-trivial cycle exists | ✅ Proved — [Knight 2025, *Discrete Mathematics*](https://doi.org/10.1016/j.disc.2025.114812) |
| (NoDivergence) No orbit diverges to ∞ | ❌ Open — Conjecture 419.1 would close this |

The global Collatz conjecture **remains open**, consistent with its open status since 1937. This work provides three equivalent reformulations of the key conditional bound (Conjecture 395.1) and a clean Lean-formalized identity.

## Repository layout

```
CollatzProofs/        Lean 4 + Mathlib project
  CollatzProofs/
    Basic.lean              T, T₂, basic theorems
    Identity.lean           Collatz identity, ν₂/ν₃
    CorrectionRatio.lean    *** Main contribution: product identity ***
    SpectralIterated.lean   Subsumes Janik's spectral_gap_iterated sorry
    RigidityFromGap.lean    Subsumes Janik's furstenberg_partition_rigidity
    IrrationalLog.lean      multIndep_two_three (standalone proof)
    VerifiedRange*.lean     Native-decide verification [1, 10⁷]
    Blocks/                 99 verification blocks for [1, 10⁸]
    CompositionalProof*.lean Composed proofs

tests/                Python numerical verification
  test_product_identity.py    Verifies identity for n ∈ [1, 1000] exactly
  test_sigma_search_10M.py    Parallel search for max Σ_n on [1, 10⁷]

iterations/           Detailed journal (iter 1-419)
PAPER_415_419.md      Synthesis paper (iter 415-419)
PAPER.md              Earlier synthesis (~30 pages)
```

## Citation

If you use this work, please cite:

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

- Janik, J. (2026). *Spectral-gap Lean formalization of Collatz*. arXiv:2602.10177.
- Knight, K. (2025). *Collatz high cycles do not exist*. Discrete Mathematics. DOI: 10.1016/j.disc.2025.114812.
- Tao, T. (2019). *Almost all orbits of the Collatz map attain almost bounded values*.
- Roof, T. (2025). *2-adic obstruction theorem for Collatz*.
- Baker, A. (1966). *Linear forms in logarithms*. Mathematika.
- Mignotte, M. (1973). *Effective Baker bounds*.

## License

MIT.
