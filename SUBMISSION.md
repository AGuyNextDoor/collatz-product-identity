# Submission Package — Collatz Product Identity

## GitHub Repository

- URL: https://github.com/AGuyNextDoor/collatz-product-identity
- License: MIT
- Lean: 4.29.1 + Mathlib v4.29.1
- Build: `cd CollatzProofs && lake build` (returns success)
- 12 theorems without `sorry` in `CollatzProofs/CorrectionRatio.lean`

## arXiv submission (manual step)

The compiled paper is at `arxiv/main.pdf` (5 pages, single-file LaTeX).

### Steps to submit on arXiv:

1. Go to https://arxiv.org/submit
2. Login or create an arXiv account
3. Choose primary category: **math.NT** (Number Theory) — secondary: **math.DS** (Dynamical Systems)
4. Upload `arxiv/main.tex` (single source file, no figures needed)
5. Title: "A Product Identity for the Collatz Correction Ratio, Formalized in Lean 4"
6. Abstract: copy from the LaTeX abstract section
7. Comments field: "5 pages. Lean 4 source: https://github.com/AGuyNextDoor/collatz-product-identity"
8. MSC class: 11B83 (Special sequences and polynomials), 68V20 (Formalization of mathematics)

**Note on endorsement:** First submission to math.NT may require endorsement by an existing arXiv author in that category. If needed, request endorsement at https://arxiv.org/auth/need-endorsement.

## ccchallenge.org submission

### Steps:

1. Sign up at https://ccchallenge.org via GitHub OAuth
2. Click "Browse Papers" → "+ Add Paper"
3. Enter BibTeX (provided below) or manual metadata
4. Click "Add formalisation" on the paper entry
5. Link to GitHub: https://github.com/AGuyNextDoor/collatz-product-identity
6. Mark "ready to be audited" once verified
7. **AI Disclosure**: declare "Claude Opus 4.7 (Anthropic) used to derive the identity and assist with Lean tactics"

### BibTeX for ccchallenge.org

```bibtex
@misc{collatz-product-identity-2026,
  author       = {AGuyNextDoor},
  title        = {A Product Identity for the Collatz Correction Ratio,
                  Formalized in Lean 4},
  year         = {2026},
  month        = may,
  eprint       = {tbd},
  archivePrefix= {arXiv},
  primaryClass = {math.NT},
  howpublished = {\url{https://github.com/AGuyNextDoor/collatz-product-identity}},
  note         = {12 theorems formalized in Lean 4 + Mathlib without sorry.
                  AI-assisted (Claude Opus 4.7).}
}
```

(Replace `tbd` with the arXiv ID once submitted.)

### Formalization metadata

- **Proof assistant**: Lean 4 (4.29.1)
- **Dependencies**: Mathlib v4.29.1
- **Main file**: `CollatzProofs/CollatzProofs/CorrectionRatio.lean`
- **Theorems formalized** (12, no `sorry`):
  - `R_ratio_zero`, `R_ratio_step_even`, `R_ratio_step_odd`
  - `R_ratio_product` (the product identity)
  - `one_plus_R_at_terminal` (Baker connection)
  - `product_eq_pow_ratio` (triple identity)
  - `R_ratio_nonneg_of_step_odd`, `R_ratio_nonneg`
  - `Sigma_n_nonneg`, `Sigma_n_mono`
  - `collatzSeq_succ`, `T_of_even`, `T_of_odd` (helpers)
- **Status**: ready to be audited

## Lean Zulip post (optional)

Channel: `#new members` or `#Mathlib`

Draft post:

> Hi all, I'd like to share a small Lean 4 formalization of a new product
> identity for the Collatz correction ratio. The main result:
>
> For every n ≥ 1 and t ≥ 0,
>   1 + R(n, t) = ∏_{i odd step < t} (1 + 1/(3 · collatzSeq(n, i)))
>
> 12 theorems proved without `sorry` in `CollatzProofs/CorrectionRatio.lean`.
> Build is clean against Mathlib v4.29.1.
>
> Connects to Baker's theorem via 1 + R(σ) = 2^ν₂ / (n · 3^ν₃) when the
> orbit terminates. Empirically the harmonic sum Σ 1/m_i is bounded by 0.69
> on [1, 10⁷] with unique champion n=993.
>
> Repo: https://github.com/AGuyNextDoor/collatz-product-identity
> Paper: arXiv:tbd
>
> Feedback welcome, especially on the algebraic odd-step proof and on whether
> the product identity is genuinely new or has appeared elsewhere.

## What you need to do manually

| Task | Tool | Time |
|---|---|---|
| Submit to arXiv | Web form at arxiv.org/submit | 30 min (+ endorsement wait) |
| Submit to ccchallenge.org | GitHub OAuth + form | 15 min |
| Post on Lean Zulip | leanprover.zulipchat.com | 5 min |

All artifacts are committed to the repo at `arxiv/`, `SUBMISSION.md`, and `README.md`.
