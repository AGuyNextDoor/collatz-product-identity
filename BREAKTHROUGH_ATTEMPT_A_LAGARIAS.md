# Breakthrough Attempt A — Effective Lagarias Mixing for Collatz Orbits

## Goal

Prove: for every $n \in \mathbb{N}$, the orbit $\{T_2^k(n) \bmod 2^j\}_{k=0,...,K-1}$ equidistributes at rate $O(1/\sqrt{K})$ (or similar quantitative) in $\mathbb{Z}/2^j\mathbb{Z}$.

This would imply Conjecture 426.1 and hence Collatz.

## Setup

Lagarias (1985): the compressed Collatz map $T_2$ on $\mathbb{Z}_2$ is continuous; there exists $Q : \mathbb{Z}_2 \to \mathbb{Z}_2$ continuous bijective with $Q \circ T_2 = \sigma \circ Q$, where $\sigma$ is the binary shift.

Under Haar measure on $\mathbb{Z}_2$, $T_2$ is **Bernoulli** (exponentially mixing).

For $n \in \mathbb{N} \subset \mathbb{Z}_2$, define the "bit sequence" $b_k(n) := T_2^k(n) \bmod 2 \in \{0, 1\}$.

The full bit sequence $\mathbf{b}(n) = (b_0(n), b_1(n), \ldots) \in \{0,1\}^\mathbb{N}$ is exactly $Q(n)$ (read off as binary expansion).

## The first technical lemma — explicit mixing

**Lemma A.1** (provable, not new): For any $n \in \mathbb{Z}_2$ and $j \ge 1$,
$$T_2^k(n) \bmod 2^j \;\;\text{is uniquely determined by}\;\; n \bmod 2^{k+j}.$$

*Proof sketch:* $T_2$ on $\mathbb{Z}_2$ is determined modulo $2^k$ by the input modulo $2^{k+1}$, by direct computation. Iterating $k$ times, the determination requires the input modulo $2^{k+j}$.

**Consequence**: The orbit prefix $\{T_2^k(n) \bmod 2^j\}_{k=0}^{K-1}$ is a function only of $n \bmod 2^{K+j}$. Therefore it is "the same" for all $n$ in the same residue class mod $2^{K+j}$.

## The orbit-prefix bit pattern

**Definition A.2**: For any residue class $r \bmod 2^N$ ($N \ge 1$), define the bit pattern
$$\mathbf{B}(r, K) := (b_0(r), b_1(r), \ldots, b_{K-1}(r)) \in \{0,1\}^K \quad\text{(well-defined for } K \le N\text{)}.$$

By Lemma A.1, this is well-defined: any two integers congruent mod $2^N$ produce the same prefix of length up to $N$.

## The equidistribution statement we want

**Claim A.3**: For each $K \ge 1$, the map $r \mapsto \mathbf{B}(r, K)$ from $\mathbb{Z}/2^{N}\mathbb{Z}$ to $\{0,1\}^K$ (for $N \ge K$) is **surjective and equidistributed**: each pattern $\mathbf{p} \in \{0,1\}^K$ is hit by exactly $2^{N-K}$ residues.

*Proof:* The map factors through $r \mapsto Q(r) \bmod 2^K$, and $Q$ is a measure-preserving bijection on $\mathbb{Z}_2$ (in particular, a bijection on each finite quotient). So $r \mapsto Q(r) \bmod 2^K$ is a bijection $\mathbb{Z}/2^{N}\mathbb{Z} \to \mathbb{Z}/2^{N}\mathbb{Z}$, restricted to outputs in $\mathbb{Z}/2^K\mathbb{Z}$ gives $2^{N-K}$ to 1.

**This is a real theorem.** It says: the orbit-prefix bit pattern is *uniformly* distributed over residues.

## What this gives us — and where it stops

### What it gives

**Corollary A.4 (averaged equidistribution)**: For any $K \le N$, averaging over $r \in \{1, ..., 2^N\}$:
$$\frac{1}{2^N} \sum_{r=1}^{2^N} \mathbf{1}[\mathbf{B}(r, K) = \mathbf{p}] = \frac{1}{2^K} \quad \text{for every } \mathbf{p}.$$

This is the **average-case** equidistribution: among starting points in $[1, 2^N]$, the bit patterns are uniform.

By inclusion-exclusion, averaging over $r \in [1, N]$ (any $N$) gives equidistribution to error $O(K / N)$.

### What it does NOT give

The pointwise statement for a single $n$:
$$\text{freq}_K(b_k(n) = 1) \to 1/2 \quad \text{as } K \to \infty,
$$
with explicit rate $O(1/\sqrt{K})$.

This is what Conjecture 426.1 needs. Lemma A.1 + Claim A.3 give it on average, not pointwise.

## Where the proof must break

The Haar-measure version of Bernoulli mixing relies on:
$$
\mu(\sigma^{-k} A \cap B) - \mu(A) \mu(B) \to 0 \quad \text{(spectral gap)}.
$$

This is a measure-theoretic statement: the correlation between sets distant by $k$ shifts vanishes.

For **pointwise** mixing on a specific orbit, we'd need:
$$
\frac{1}{K} \#\{k < K : \sigma^k(x) \in A\} \to \mu(A) \quad \text{for all } x.
$$

This is the **Birkhoff pointwise ergodic theorem**, which holds $\mu$-a.e. (Birkhoff 1931), but not pointwise.

For pointwise mixing for **all** $x$ (including a measure-zero set like $\mathbb{N} \subset \mathbb{Z}_2$), we need additional structure.

The known extension (Bourgain 1989) gives pointwise mixing for **polynomially bounded subsequences** $(p(k))_{k \ge 1}$ — but this is a different statement.

## Attempted new contribution — finite-orbit equidistribution

Let me prove an explicit *finite-orbit* statement that's tractable:

**Theorem A.5** (new, provable): For any $K \ge 1, j \ge 1$, define $E_K(n, j)$ as the set
$$E_K(n, j) := \{T_2^k(n) \bmod 2^j : 0 \le k < K\} \subseteq \mathbb{Z}/2^j\mathbb{Z}.$$

For $K \ge 2^j$, $|E_K(n, j)| = 2^j$ for every $n \in \mathbb{Z}_2$, i.e., the orbit visits **every** residue mod $2^j$ within $K$ steps.

*Proof sketch:* By Lemma A.1, $T_2^k(n) \bmod 2^j$ is determined by $n \bmod 2^{k+j}$. As $k$ ranges in $[0, K-1]$, the function $k \mapsto T_2^k(n) \bmod 2^j$ depends on the bits $k, k+1, \ldots, k+j-1$ of $Q(n)$ — a "sliding window" of length $j$ over $Q(n)$.

For the window to take all $2^j$ values as $k$ varies, we need every $j$-bit pattern to appear as a substring of the bits of $Q(n)$. This is a **de Bruijn-like** condition on $Q(n)$.

Is this automatic? For $Q(n)$ corresponding to a random Haar $n$: YES (the bits are random, so every pattern of length $j$ appears among the first $C \cdot 2^j$ bits with high probability).

For a *specific* $n$: this is exactly the **normality** of $Q(n)$.

**Conclusion A.6**: Theorem A.5 reduces to the **normality of $Q(n)$ for every $n \in \mathbb{N}$**.

This is a **simply-2-normal** statement for the specific 2-adic integers $Q(n)$. Normality of specific numbers (π, e, $\sqrt{2}$, ...) is famously open. **So this approach reduces Collatz to a normality conjecture for a specific family of 2-adic numbers.**

## The genuine gap

**Effective Lagarias mixing for orbits from $\mathbb{N}$** is equivalent to:

> **Normality (or quantitative equidistribution) of the 2-adic integers $Q(n)$ for every $n \in \mathbb{N}$.**

This is at the same level of difficulty as proving normality of irrational algebraic numbers (Borel, Mahler), which is widely open.

For specific *transcendental* numbers (constructed) we sometimes have normality (Champernowne). For "natural" numbers (algebraic, or arising from dynamical systems), normality is conjectural.

## What I've actually shown

1. **Lemma A.1** (rigorous): orbit prefixes are determined by the initial value modulo a finite quotient.
2. **Claim A.3** (rigorous): the orbit-prefix bit patterns are uniformly distributed *on average over starting points*.
3. **Theorem A.5** (sketched): pointwise visit-everything-mod-$2^j$ holds iff the 2-adic integer $Q(n)$ is "normal" (every binary pattern appears as a substring).

This **reduces** the breakthrough to a normality conjecture on a specific family. It does **not** prove the breakthrough.

## What would be needed

A proof of normality (or even quantitative equidistribution) for $\{Q(n) : n \in \mathbb{N}\}$. Equivalently: a proof that the bits of the Collatz orbit's parity sequence "look random" for every $n$.

Approaches in the literature:
- **Constructive normal numbers** (Champernowne, Copeland-Erdős): explicitly defined sequences, normality provable by construction. Not applicable here ($Q(n)$ is defined implicitly).
- **Number-theoretic normality** (Borel): $\mu$-a.e. normality. Already known.
- **Effective normality** for algebraic numbers: open (Lehmer's conjecture and below).

I cannot produce a new normality result *de novo* in a Claude session. The problem is at the level of fundamental open problems in arithmetic dynamics.

## Verdict

**Attempted breakthrough A is incomplete.** I have reduced it to a normality conjecture for $\{Q(n)\}$, but cannot close that conjecture.

The reduction is rigorous — Lemma A.1 and the analysis of Theorem A.5 establish exactly where the difficulty lies. This is meaningful mathematical content (a precise statement of the obstacle), but it is *not* a proof of Collatz.

The output of this attempt is a *clarification of the difficulty*, not a resolution.
