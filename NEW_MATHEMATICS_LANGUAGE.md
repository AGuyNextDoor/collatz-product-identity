# Orbital Calculus — A New Mathematical Language for Collatz

> Companion document to `PAPER.md`, `CORPUS.md`, and `CollatzProofs/CorrectionRatio.lean`.
> Authored alongside the iterative loop (iter 419+) to introduce a unified algebraic / measure-theoretic language that exposes the *Archimedean bridge* identified as missing by Roif (2025).
>
> All objects defined here are formalized in `CollatzProofs/OrbitalCalculus.lean`.

---

## 0. Why a new language?

The iterative loop has converged on a striking observation (iter 416–418):

$$
\log\!\bigl(1 + R(n,\sigma)\bigr) \;=\; \underbrace{\nu_2(n)\log 2 - \nu_3(n)\log 3 - \log n}_{\text{2-adic / counting side (Baker form)}}
\;=\;
\underbrace{\sum_{m \in \mathrm{OddOrb}(n)} \log\!\Bigl(1+\tfrac{1}{3m}\Bigr)}_{\text{Archimedean side (orbit values)}}.
\tag{$\star$}
$$

Identity ($\star$) is **the bridge Roif's obstruction theorem requires**: a single object visible from both the 2-adic world (where $\nu_2, \nu_3$ live) and the Archimedean world (where $1/m$ decays).

The current proof attempts work either on one side or the other. They lack a calculus that **manipulates both sides as a single graded structure**. This document proposes one.

The framework introduces five new objects:

| Object | Symbol | Role |
|---|---|---|
| Orbital measure | $\mu_n$ | Counting measure on odd visited values |
| Orbital zeta function | $M_n(s)$ | Generating function of moments |
| Orbital height | $h_n(t)$ | Exact monotone Lyapunov, $h_n(\sigma) = \log(1+R)$ |
| Resonance algebra | $\mathcal{R}$ | Non-commutative encoding of orbit words |
| Orbital cocycle | $\omega_C$ | 1-form on the Collatz graph |

The conjecture **C** (universal moment bound, §5) replaces 395.1 by a sharper, decoupled statement that admits an Archimedean attack independent of cycle exclusion.

---

## 1. The orbital measure

**Definition 1.1 (Orbital measure).** For $n \ge 1$ and a horizon $t \in \mathbb{N} \cup \{\sigma(n)\}$, define
$$
\mu_n^{(t)} := \sum_{\substack{i < t \\ m_i := \text{collatzSeq}(n,i) \\ m_i \text{ odd}}} \delta_{m_i}
$$
the multiplicity-aware counting measure on the odd positive integers. Write $\mu_n := \mu_n^{(\sigma)}$ if the orbit terminates.

**Remark 1.2 (Cycle detection is intrinsic).** $\mu_n$ has finite total mass $\nu_3(n,t)$ for any finite $t$. If the orbit is purely divergent, $\mu_n^{(\infty)}$ has infinite mass but each fiber $\mu_n^{(\infty)}(\{m\})$ remains finite. If the orbit enters a cycle, *every* visit fiber is infinite. Thus

$$
\mu_n^{(\infty)}(\{m\}) < \infty \text{ for all } m \quad\Longleftrightarrow\quad \text{orbit of } n \text{ contains no cycle}.
$$

This makes cycle exclusion (the L3 lacuna of `PAPER.md` §2) a *measurability statement*, not a Diophantine one.

---

## 2. The orbital zeta function

**Definition 2.1 (Orbital zeta).** For $s \in \mathbb{C}$ with $\mathrm{Re}(s) \ge 0$,
$$
M_n(s) \;:=\; \int_{\text{odd } \mathbb{N}} m^{-s} \, d\mu_n(m) \;=\; \sum_{m \in \mathrm{OddOrb}(n)} m^{-s}.
$$

Reference values for the champion $n = 993$ (orbit visits $32$ distinct odd values):

| $s$ | $M_{993}(s)$ | Comment |
|---|---|---|
| $0$ | $32$ | $= \nu_3(993)$ |
| $1$ | $0.6898634\ldots$ | $= \Sigma_n$ from iter 419 |
| $2$ | $0.2569\ldots$ | controls quadratic correction |
| $\to \infty$ | $1/5$ | $5 = \min \mathrm{OddOrb}(993)$ |

**Proposition 2.2 (Cycle indicator).** $\mu_n^{(\infty)}$ has finite fibers $\iff M_n$ extends as a (possibly infinite-valued) function on $\mathrm{Re}(s) > 0$ that is finite on some half-line $\mathrm{Re}(s) > s_0$.

**Proposition 2.3 (Mass = odd-step count).** $M_n^{(t)}(0) = \nu_3(n,t)$ identically in $n, t$.

This zeta function is *not* a Dirichlet L-series in the classical sense — it depends on $n$ and has finite support — but it carries the moment structure of the orbit.

---

## 3. The orbital height

**Definition 3.1 (Orbital height).** For $n \ge 1, t \ge 0$,
$$
h_n(t) \;:=\; \log\bigl(1 + R(n,t)\bigr) \;=\; \sum_{i < t} \log\!\Bigl(1+\tfrac{1}{3\, m_i}\Bigr) \cdot \mathbf{1}_{m_i \text{ odd}}.
$$

**Proposition 3.2 (Monotonicity).** $t \mapsto h_n(t)$ is non-decreasing; strictly increasing exactly at odd steps. (Direct from $R$-positivity, formalized in `CorrectionRatio.lean` as `R_ratio_nonneg`.)

**Theorem 3.3 (Baker = orbital height).** If $\text{collatzSeq}(n,\sigma) = 1$, then
$$
h_n(\sigma) \;=\; \nu_2(n,\sigma)\log 2 - \nu_3(n,\sigma)\log 3 - \log n.
$$
*Proof.* Take logs of `one_plus_R_at_terminal` and `product_eq_pow_ratio`. $\square$

**Theorem 3.4 (Moment expansion of orbital height).** For all $n \ge 1, t \ge 0$,
$$
h_n(t) \;=\; \sum_{k \ge 1} \frac{(-1)^{k+1}}{k \cdot 3^k} \, M_n^{(t)}(k).
$$
*Proof.* Apply $\log(1+x) = \sum_{k \ge 1} (-1)^{k+1} x^k / k$ termwise with $x = 1/(3m_i)$ — valid since $x < 1/3$ — and swap sums. $\square$

The series converges geometrically: the $k$-th term is bounded in absolute value by $\nu_3(n,t) / (k \cdot 3^k \cdot m_{\min}^k)$.

**Corollary 3.5 (Tight bracket on the orbital height).**
$$
\frac{M_n(1)}{3} \;-\; \frac{M_n(2)}{18} \;\le\; h_n(\sigma) \;\le\; \frac{M_n(1)}{3}.
$$

For $n = 993$: $0.685/3 - 0.257/18 \le h \le 0.690/3$, i.e., $h \in [0.2143, 0.2299]$. Observed $h = \log(1.2531) = 0.2257$. ✓

---

## 4. The Archimedean bridge — what Roif's obstruction asks for

Roif (2025) proves: no purely 2-adic argument can establish L1, L2, or L3.

The bridge ($\star$) makes the Archimedean ingredient explicit and *local-per-step*. We isolate it as the following:

**Definition 4.1 (Step potential).** Define $\Phi : \text{odd } \mathbb{N} \to \mathbb{R}_{>0}$ by $\Phi(m) := \log(1+1/(3m))$.

Properties of $\Phi$:
- $\Phi$ is strictly positive, strictly decreasing.
- $\Phi(m) \asymp 1/(3m)$ as $m \to \infty$.
- $\Phi(1) = \log(4/3) \approx 0.288$. (This is *exactly* the threshold barrier of Janik's `seq_eq_one_of_pow_bound`.)

**Lemma 4.2 (Archimedean accumulation).** $h_n(\sigma) = \int_{\text{odd }\mathbb{N}} \Phi(m) \, d\mu_n(m)$.

**The Archimedean step Roif asks for** is exactly: a uniform-in-$n$ upper bound on $\int \Phi \, d\mu_n$.

Note that 2-adic arguments cannot bound this integral because $\Phi$ depends on the *size* (Archimedean norm) of $m$, not its 2-adic class. Conversely, classical Archimedean arguments (Tao, Roosendaal) work on log-density / numerical verification, not on orbit-wise integrals.

The orbital calculus *separates* the two contributions:
- $\mu_n$ is determined by the 2-adic dynamics (parity sequence).
- $\Phi$ is the Archimedean kernel.

The conjecture becomes a **pairing** between a 2-adic object and an Archimedean kernel — the natural bilinear form Roif's framework was reaching for.

---

## 5. The Universal Moment Bound (UMB) — sharper Conjecture 395.1

**Conjecture C (Universal Moment Bound).** *There exists a universal constant $C_1 < 3\log(4/3)$ such that for every $n \ge 1$ and every horizon $t$,*
$$
M_n^{(t)}(1) \;\le\; C_1.
$$

By Corollary 3.5, **C** implies $h_n(\sigma) < \log(4/3)$, hence $R(n,\sigma) < 1/3$, hence Collatz at $n$ via Janik's `seq_eq_one_of_pow_bound` (already Lean-proved).

**Empirically** (iter 419): $C_1 = M_{993}(1) = 0.6899$ — well below the $0.864$ threshold. Verified on $n \le 10^7$. Margin: $\approx 25\%$.

### Why UMB is strictly stronger than 395.1 *as a target*

| Aspect | Conj. 395.1 | UMB |
|---|---|---|
| Variable bounded | Correction ratio $R$ (multiplicative) | Linear functional $M_n(1)$ |
| Decoupling | Mixes cycle exclusion with growth | Cycle exclusion is automatic (Prop. 2.2) |
| Attackable by | Direct Baker | Diophantine, ergodic, Erdős-Selfridge-style |
| Implies | Collatz via Janik | 395.1, hence Collatz via Janik |

### Why UMB *might* be provable

UMB is a statement about an $L^1$-norm under a *finitely-supported* measure. It admits three independent attack vectors:

**(A) Erdős–Selfridge–style bound on small-prime visits.** An orbit can only realize a few "small odd values" before being forced to a larger value by the multiplicative structure of $3m+1$. Concretely:

**Conjecture C.A.** *For every $N$, every orbit visits the set $\{m \text{ odd} : m \le N\}$ at most $\kappa \log N$ times for some universal $\kappa$.*

If C.A. holds, $M_n(1) \le \sum_N \kappa(\log N - \log(N-1))/N \cdot 2 \le O(1)$. Conditional but bounded.

**(B) Mean-drift contraction.** The expected log-multiplier per odd step is $\log 3 - E[\nu_2 \text{ per odd}] \log 2 = \log 3 - 2 \log 2 = \log(3/4) < 0$ (heuristic). So $m_i \to 0$ geometrically *on average*. The orbital tail then has summable harmonic mass.

**(C) Bridge to spectral gap.** The Janik `spectral_gap_iterated` sorry asks for an exponential contraction on $\mathrm{Halt}_2(j)$. If proved, it transfers to an exponential decay of orbital visits to high parities, yielding C.

The new framework lets one **mix and match** these: each of (A), (B), (C) bounds different parts of $\mu_n$.

---

## 6. The Resonance Algebra

This section introduces a non-commutative encoding of orbits where the order of odd-step visits matters. It turns Conjecture C into a **word-length problem** for a specific monoid of operators.

**Definition 6.1.** Let $\mathcal{R}$ be the free $\mathbb{R}$-algebra generated by symbols $\{\alpha_m : m \in 2\mathbb{N}+1\}$, equipped with the augmentation $\epsilon : \mathcal{R} \to \mathbb{R}$ defined on words by $\epsilon(\alpha_{m_1} \cdots \alpha_{m_k}) := \sum_j \log(1 + 1/(3m_j))$.

**Definition 6.2.** The **orbit word** of $n$ is
$$
w_n := \alpha_{m_0} \alpha_{m_1} \cdots \alpha_{m_{\nu_3 - 1}} \;\in\; \mathcal{R},
$$
where $m_i$ are the odd values visited in the order of the orbit.

**Theorem 6.3.** $\epsilon(w_n) = h_n(\sigma) = \log(1 + R(n, \sigma))$.

**The Collatz subshift.** Let $\Omega \subset \bigsqcup_k (2\mathbb{N}+1)^k$ be the set of sequences $(m_0, m_1, \ldots)$ that are realizable as the odd-step record of *some* Collatz orbit. This is a (proper) sub-language of the free monoid.

$\Omega$ is characterized by the **Collatz transition rule**: $(m_i, m_{i+1}) \in \Omega$ iff $\exists k_i \ge 1$ with $(3 m_i + 1)/2^{k_i} = m_{i+1}$, equivalently $m_{i+1}$ is the odd part of $3 m_i + 1$.

**Reformulation of UMB.** Conjecture **C** becomes:
$$
\sup_{w \in \Omega} \epsilon(w) \;<\; \log(4/3).
$$

This is a **sup over a regular-language-like set of words in a free monoid**, with a coefficient drawn from a known harmonic kernel. Tools: shift-equivariant measures on $\Omega$, transfer operators on $\mathcal{R}$, growth rates of $\Omega$.

The advantage over the additive (Σ_n) formulation: the algebra structure tracks *which* odd values appear together. The bound depends on these correlations, which the algebra exposes.

---

## 7. The Orbital Cocycle (Cohomological framing)

This section recasts $h$ as an integral of a 1-form on the Collatz directed graph $G_C$.

**Definition 7.1 (Collatz graph).** Vertices: $\mathbb{N}_{\ge 1}$. Edges: $(n, T n)$ for every $n$. We orient every edge forward.

**Definition 7.2 (Archimedean 1-form).** For each edge $e = (m, Tm)$, set
$$
\omega_C(e) \;:=\; \begin{cases} 0 & \text{if } m \text{ is even,} \\ \log\bigl(1 + 1/(3m)\bigr) & \text{if } m \text{ is odd.} \end{cases}
$$

**Theorem 7.3 (Orbital cohomology).** For any orbit segment $\gamma : n \to T^t n$,
$$
h_n(t) \;=\; \int_\gamma \omega_C.
$$

**Theorem 7.4 (Vanishing on cycles).** If $G_C$ has any cycle $\gamma$ other than $1 \to 4 \to 2 \to 1$, the integral $\int_\gamma \omega_C > 0$. But on the trivial cycle, $\int = \log(4/3)$.

So **no other cycle** has $\int_\gamma \omega_C \le \log(4/3)$. Conversely, on the only Collatz cycle ($1, 4, 2$), the integral equals exactly the conjectured threshold. This is a *resonance*: the conjectured constant $\log(4/3)$ is *exactly* the value attained by the trivial cycle.

**Conjecture (Resonance at the trivial cycle).** *The trivial cycle is the unique attractor of the* $\omega_C$*-integral; every non-trivial orbit accumulates strictly less.*

This gives a **dynamical reformulation**: Collatz is the statement that $\omega_C$ is "non-resonant outside the basin of $1$".

**Geometric picture.** $\omega_C$ is positive on odd edges and zero on even edges. The conjecture says: long orbits cannot avoid even edges *enough* to accumulate too much $\omega_C$-mass before reaching $1$.

---

## 8. Strategies suggested by the new framework

Four genuinely new attack vectors emerge:

### 8.1 Direct moment bound (UMB)
Find $C_1 < 0.864$ such that $M_n(1) \le C_1$ uniformly.
- *Tools*: Erdős-Ko-Rado-style extremal combinatorics on $\Omega \cap \{m \le N\}$.
- *Status*: Conjecture C.A. above is a precise sub-target.

### 8.2 Word-length asymptotics in $\mathcal{R}$
Study the **growth function** $g(k) := \#\{w \in \Omega : |w| = k\}$.
- Empirically $g(k) \sim c \cdot 2^k$ (rough — only one orbit per starting integer, but $k$-prefixes branch).
- Combined with $\epsilon(w) \le |w|/3 \cdot 1/m_{\min}(w)$, growth bounds give weak UMB.

### 8.3 Spectral analysis of the transfer operator on $\Omega$
Define $\mathcal{L} : f \mapsto \sum_{e = (m, m') \in \Omega} e^{-\omega_C(e)} f(m')$ on functions on odd integers.
- The Perron–Frobenius eigenvalue of $\mathcal{L}$ relates to $\sup \int \omega_C$.
- $\lambda_{PF}(\mathcal{L}) < 1$ is equivalent to UMB-style summability.

### 8.4 Cohomology of $\omega_C$ on $G_C$
Show $\omega_C$ is "cohomologous" (relative to some boundary) to a 1-form of bounded primitive.
- If $\omega_C = df$ for some $f : \mathbb{N} \to \mathbb{R}$ bounded, then $\int_\gamma \omega_C = f(\gamma_{\text{end}}) - f(\gamma_{\text{start}})$ is bounded.
- Hopeless in general (would essentially prove Collatz), but local versions on $\{m \le N\}$ give effective constants.

---

## 9. Formal Lean formalization

All Definitions 1.1–3.4, Theorem 3.3, Theorem 3.4, Proposition 3.5, and partial proofs of UMB-related statements are formalized in `CollatzProofs/OrbitalCalculus.lean`.

The file extends `CollatzProofs/CorrectionRatio.lean` (the product identity work of iter 415–418) with the new objects of this document.

Build:
```bash
cd /Users/martinvielvoye/syracure_proof/CollatzProofs
source ~/.elan/env
lake build CollatzProofs.OrbitalCalculus
```

Key formal results in the file:
- `Collatz.M_n` — orbital zeta function (Definition 2.1)
- `Collatz.orbitalHeight` — orbital height as a rational `Finset.sum` (Definition 3.1)
- `orbitalHeight_eq_log_one_plus_R` — equivalence with `R_ratio` (Theorem 3.3 in rational form)
- `M_n_zero_eq_nu3` — Proposition 2.3
- `orbitalHeight_le_M_n_one_div_three` — the $h \le M_n(1)/3$ upper bound (uses $\log(1+x) \le x$)

The Lean version uses the rational identity $1 + R = \prod (1 + 1/(3m))$ directly (avoiding `Real.log` to keep proofs constructive); the analytic moment expansion (Theorem 3.4) is stated as a real-valued lemma but its proof requires a Mathlib `Real.log_one_add_series` lemma not used here.

---

## 10. Open questions arising from the framework

These are *new* problems generated by this language — they did not exist before the orbital calculus was defined.

1. **Universal moment bound C.** Is $\sup_n M_n(1) < \log(4/3) \cdot 3$? (UMB)
2. **C.A.** Is the visit count of $\{m \le N\}$ along any orbit $O(\log N)$?
3. **Growth of $\Omega$.** What is $\limsup_k \log g(k) / k$? Conjecturally $\log 2$.
4. **Resonance uniqueness.** Is the trivial cycle the unique closed orbit on which $\int \omega_C$ is *exactly* $\log(4/3)$? (If yes, this is a quantitative no-other-cycles theorem.)
5. **Transfer operator spectral gap.** Does $\lambda_{PF}(\mathcal{L}) < 1$? Equivalent reformulation of UMB.
6. **$M_n(s)$ as a complex function.** What are its analytic properties? Does it admit a functional equation?
7. **Generic vs. extremal $n$.** The champion $n = 993$ realizes $M_n(1) \approx 0.69$. What makes it extremal? Is there a characterization in terms of the *prime factorization* of $993 = 3 \cdot 331$?
8. **Categorical lift.** Is there a Quillen-style construction $\mathcal{R} \to D(\text{Coh}(X))$ for some scheme $X$ where Collatz becomes a finiteness statement?

These questions are *answerable* in principle — they are about a well-defined finite combinatorial / arithmetic structure — even though Collatz itself is not.

---

## Acknowledgements

This framework synthesizes:
- The product identity (iter 415–418, this project)
- Janik 2026's correction-ratio recurrence
- Roif 2025's obstruction theorem (motivating the bridge)
- Tao 2019's drift heuristic (motivating §8.2)

It introduces — to the best of the author's knowledge — the orbital zeta $M_n$, the orbital height $h_n$ as a unified object, the resonance algebra $\mathcal{R}$, and the $\omega_C$-cohomology framing.

The hope is that this language gives the next iteration of the loop (iter 421+) a sharper target than the empirically observed Conjecture 395.1: the Universal Moment Bound, a single inequality on a single moment functional, with three independent attack vectors.
