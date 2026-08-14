# Submission Package — Collatz Product Identity

## Note on the repository layout

Until now the published repository contained **no `.lean` file at all**, despite its first
commit being titled "Collatz product identity formalized in Lean 4". The cause: the old
`CollatzProofs/` directory held a nested `.git`, so git treated it as an embedded repository
and skipped it silently on every `git add`.

That nested `.git` was not a lost repository — it was the scaffolding artifact of
`lake new CollatzProofs math`, which runs `git init` when creating a project (the untouched
template `.github/workflows/`, the one-line `/.lake` gitignore and the unmodified template
`README.md` were all still in place). It held 0 commits, 0 refs and no remote.

The Lean project has therefore been re-created at **`formalization/`**, free of any nested
repository, and is now tracked normally: 121 `.lean` files, builds clean, axiom trace
verified from the new location.

The stale `CollatzProofs/` directory (and the abandoned `lean/` scaffold) are still on disk
but are not tracked and will not be published. They can be deleted at leisure to reclaim
roughly 14 GB:

```bash
rm -rf CollatzProofs lean
```

Note that `formalization/.lake` is currently a symlink into `CollatzProofs/.lake`, used to
avoid re-downloading Mathlib. Deleting `CollatzProofs/` breaks it; afterwards run
`cd formalization && lake exe cache get` once to restore a local build.

## Repository state

- URL: https://github.com/AGuyNextDoor/collatz-product-identity
- License: MIT
- Lean: 4.29.1 + Mathlib v4.29.1
- Build: `cd formalization && lake exe cache get && lake build` — succeeds, **no `sorry` warning**
- Axiom trace: `cd formalization && lake env lean CollatzProofs/Audit.lean` — 24 theorems, all on
  `[propext, Classical.choice, Quot.sound]`, no `sorryAx`, no `Lean.ofReduceBool`

## arXiv submission (manual step)

The compiled paper is at `arxiv/main.pdf` (6 pages, single-file LaTeX).

1. Go to https://arxiv.org/submit
2. Login or create an arXiv account
3. Primary category: **math.NT** (Number Theory) — secondary: **math.DS** (Dynamical Systems)
4. Upload `arxiv/main.tex` (single source file, no figures needed)
5. Title: "A Product Identity for the Collatz Correction Ratio, Formalized in Lean 4"
6. Abstract: copy from the LaTeX abstract section
7. Comments field: "6 pages. Lean 4 source: https://github.com/AGuyNextDoor/collatz-product-identity"
8. MSC class: 11B83 (Special sequences and polynomials), 68V20 (Formalization of mathematics)

**Note on endorsement:** a first submission to math.NT normally requires endorsement by an
existing arXiv author in that category. Request it at
https://arxiv.org/auth/need-endorsement. This can take days, or not come at all — budget for
it rather than assuming the 30-minute path.

**Recommended order:** post on the Lean Zulip *first* (below) and wait for the novelty
question to come back before submitting. The identity is an elementary telescoping; if it
turns out to be known, you want to reframe the paper around the formalization rather than
have a referee point it out.

## ccchallenge.org submission

1. Sign up at https://ccchallenge.org via GitHub OAuth
2. "Browse Papers" → "+ Add Paper"
3. Enter the BibTeX below or manual metadata
4. "Add formalisation" on the paper entry
5. Link to GitHub: https://github.com/AGuyNextDoor/collatz-product-identity
6. Mark "ready to be audited" once the prerequisite above is done
7. **AI Disclosure** (mandatory): declare that a large language model (Anthropic's Claude)
   derived the identity and wrote the Lean tactic scripts. Fill in the exact model version
   you used — do not guess it.

### BibTeX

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
  note         = {Lean 4 + Mathlib formalization, no sorry, axiom-traced.
                  AI-assisted; see repository AI disclosure.}
}
```

(Replace `tbd` with the arXiv ID once submitted.)

### Formalization metadata

- **Proof assistant**: Lean 4 (4.29.1)
- **Dependencies**: Mathlib v4.29.1
- **Main files**: `formalization/CollatzProofs/CorrectionRatio.lean`,
  `formalization/CollatzProofs/OrbitalCalculus.lean`
- **Audit entry point**: `formalization/CollatzProofs/Audit.lean`
- **Theorems formalized without `sorry`**:
  - *Product identity*: `R_ratio_zero`, `R_ratio_step_even`, `R_ratio_step_odd`,
    `R_ratio_product`, `one_plus_R_at_terminal`, `product_eq_pow_ratio`,
    `R_ratio_nonneg_of_step_odd`, `R_ratio_nonneg`, `Sigma_n_nonneg`, `Sigma_n_mono`,
    `three_R_le_Sigma_times`, `correction_one_one`, and the step helpers
    `collatzSeq_succ`, `nu2_succ_*`, `nu3_succ_*`, `T_of_even`, `T_of_odd`
  - *Orbital calculus*: `M_n_zero_eq_nu3`, `M_n_one_eq_Sigma_n`,
    `orbitalProduct_eq_one_plus_R`, `one_plus_Sigma_div_three_le_orbitalProduct`,
    `R_ratio_ge_Sigma_n_div_three`, `orbitalProduct_le_one_div_one_sub_Sigma_div_three`,
    `three_R_le_Sigma_times_via_orbital`, `R_ratio_bracket`, `UMB_bounds_R_ratio`,
    `UMB_threshold_for_one_third`, `R_ratio_two_mul`
  - *Multiplicative Collatz Identity*: `orbital_factorization`,
    `multiplicativeCollatzIdentity_holds` — `2^ν₂ · ∏m = n · ∏(3m+1)` at termination
- **Declare to the auditor, up front** (they will find these anyway, and volunteering them
  is what distinguishes an honest submission):
  - `Exploratory.lean` contains exactly one `sorry`; nothing imports it.
  - `VerifiedRange*.lean`, `Blocks/*`, `CompositionalProof*` and `SymbolicResidueDescent`
    use `native_decide` and are therefore not kernel-checked. They are excluded from the
    root library and must be built explicitly.
  - Conjecture 419.1 is empirical, not proved, and no conditional resolution of Collatz is
    claimed from it.
- **Status**: ready to be audited

## Lean Zulip post

Channel: `#new members` (or `#Mathlib` if you prefer).

> Hi all — I'd like to share a small Lean 4 formalization and ask a literature question.
>
> For every n ≥ 1 and t ≥ 0,
>   1 + R(n, t) = ∏_{i < t, odd step} (1 + 1/(3 · collatzSeq(n, i)))
>
> where R is the normalized correction term in the classical closed form
> T^t(n)·2^ν₂ = n·3^ν₃ + correction(n,t). At termination the product collapses to
> 2^ν₂ / (n · 3^ν₃), i.e. a linear form in log 2 and log 3.
>
> It builds clean against Mathlib v4.29.1 with no `sorry`, and `Audit.lean` traces every
> result to just [propext, Classical.choice, Quot.sound] — nothing goes through
> `native_decide`.
>
> **My actual question**: the derivation is a two-line telescoping of the classical
> closed form, so I would not be surprised if this identity is already known in an
> equivalent form (Terras/Everett-style parity vector analysis, or Lagarias' survey).
> I have not managed to find it stated this way. Does anyone recognise it?
>
> Repo: https://github.com/AGuyNextDoor/collatz-product-identity
>
> Feedback also welcome on the odd-step algebraic proof.

## What you need to do manually

| Task | Tool | Time |
|---|---|---|
| Push the commit that adds `formalization/` | shell | 1 min |
| Post on Lean Zulip, wait for novelty answer | leanprover.zulipchat.com | 5 min + wait |
| Submit to ccchallenge.org | GitHub OAuth + form | 15 min |
| Submit to arXiv | Web form at arxiv.org/submit | 30 min + endorsement wait |

## Corrections applied to this package

Recorded here so the diff is reviewable:

- **arXiv ID for the Janik reference was wrong.** `arXiv:2602.10177` is *"Towards Autonomous
  Mathematics Research"* (Feng, Trinh et al.), an unrelated paper. Janik's Collatz
  formalization exists as a paywalled Substack post (Feb 2026); no public repository or
  preprint could be located. The citation now points at the Substack with that caveat, and
  the paper no longer depends on it.
- **The closed-form identity is not Janik's.** It is the classical parity-vector identity
  (Terras 1976, Everett 1977; see Lagarias' survey). Attribution corrected throughout.
- **Knight's result was overstated.** Knight excludes *high cycles*; nontrivial *circuits*
  were excluded by Steiner (1977). The two together cover the cycle side. Both are now cited.
- **The `Roof/Roif 2025` "2-adic obstruction theorem"** could not be verified — the name is
  even spelled inconsistently across the notes. It was cited in the bibliography but never
  in the body, and has been removed from the paper.
- **Novelty claims softened** in abstract, introduction and README: no priority is claimed
  for the identity.
- **Conditional-Collatz claim removed** from the Σ-bound conjecture section.
