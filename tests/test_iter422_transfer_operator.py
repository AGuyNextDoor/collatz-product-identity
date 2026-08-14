"""
Iter 422 — Numerical computation of the transfer operator L for the Collatz subshift Ω.

Definition (Section 8.3 of NEW_MATHEMATICS_LANGUAGE.md):
  L : functions on odd integers → functions on odd integers,
  (L f)(m) = e^{-Φ(m')} f(m')  where m' is the unique Collatz odd-successor of m,
  Φ(m) = log(1 + 1/(3m)).

The spectral radius of L (Perron-Frobenius eigenvalue) controls the asymptotic
accumulation of the orbital height: if λ_PF(L) < 1, then UMB holds.

We restrict to odd integers m ≤ N (finite truncation), drop edges where the
successor exceeds N, and compute the largest eigenvalue numerically.

Conjecture (iter 420 question #5): λ_PF(L_N) < 1 for all N, with limit as N → ∞.
"""

import sys
import numpy as np
from scipy.sparse import lil_matrix, csr_matrix
from scipy.sparse.linalg import eigs


def odd_part(m: int) -> int:
    while m % 2 == 0:
        m //= 2
    return m


def collatz_odd_successor(m: int) -> int:
    """Given odd m ≥ 3, return odd_part(3m+1)."""
    return odd_part(3 * m + 1)


def build_transfer_matrix(N: int):
    """Build the truncated transfer operator on odd integers in [3, N].
    Returns (matrix, list_of_odd_integers).
    Rows/cols are indexed by odd m in [3, N].
    L[i, j] = e^{-Φ(m_j)} if m_i is the Collatz odd-successor of m_j, else 0.
    (Adjoint convention: column m_j → row m_i = T_odd(m_j).)

    Equivalently: (L f)(m_j) is the value at the successor scaled by the weight.
    """
    odds = list(range(3, N + 1, 2))  # 3, 5, 7, ..., N
    idx = {m: i for i, m in enumerate(odds)}
    n = len(odds)
    L = lil_matrix((n, n))

    for j, m in enumerate(odds):
        m_next = collatz_odd_successor(m)
        if m_next == 1:
            continue  # absorbing state; drops out of L
        if m_next > N:
            continue  # excursion outside truncation
        i = idx[m_next]
        weight = 1.0 / (1.0 + 1.0 / (3.0 * m))  # = e^{-Φ(m)} = 3m/(3m+1)
        L[i, j] = weight

    return csr_matrix(L), odds


def compute_spectral_radius(N: int) -> tuple:
    L, odds = build_transfer_matrix(N)
    n = L.shape[0]
    if n == 0:
        return 0.0, 0
    try:
        # Compute the few largest-magnitude eigenvalues.
        k = min(6, n - 2)
        if k < 1:
            return float(L.toarray().max()), n
        vals, _ = eigs(L, k=k, which="LM", maxiter=2000)
        return float(max(abs(v) for v in vals)), n
    except Exception as e:
        # Fallback: dense computation.
        try:
            dense = L.toarray()
            vals = np.linalg.eigvals(dense)
            return float(max(abs(v) for v in vals)), n
        except Exception as e2:
            print(f"  Failed at N={N}: {e2}", file=sys.stderr)
            return -1.0, n


def main():
    print("# Iter 422 — Transfer operator spectral radius for the Collatz subshift Ω")
    print("# L f(m) := e^{-Φ(T_odd(m))} · f(T_odd(m))  ;  Φ(m) = log(1+1/(3m))")
    print("# Edges with successor > N are dropped (truncation).")
    print(f"# {'N':>6} {'|Ω_N|':>8} {'λ_PF':>10} {'log(λ)':>10}")
    print(f"# {'-'*50}")

    sizes = [50, 100, 200, 500, 1000, 2000, 5000, 10000]
    for N in sizes:
        lam, n = compute_spectral_radius(N)
        log_lam = np.log(lam) if lam > 0 else float("nan")
        print(f"  {N:>6} {n:>8} {lam:>10.6f} {log_lam:>10.6f}")

    # Hypothesis: if λ_PF(L_N) < 1 stably, then UMB-style bound on h_n.
    print()
    print("Interpretation:")
    print("- λ < 1 means the transfer operator is a strict contraction on the truncated subshift.")
    print("- Equivalently: orbital height accumulates at a sub-additive rate.")
    print("- Conjecture C.5: λ_PF(L_N) bounded away from 1 as N → ∞ ⟹ UMB.")


if __name__ == "__main__":
    main()
