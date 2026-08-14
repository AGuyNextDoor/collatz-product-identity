"""
Iter 421 — Empirically test the growth rate of the Collatz subshift Ω.

Definition: a "Collatz odd-step prefix of length k" is a sequence (m_0, m_1, ..., m_{k-1})
of distinct positive odd integers such that for each i, the odd part of (3·m_i + 1) is m_{i+1}.

g(k) := |{distinct odd-step prefixes of length k arising from some Collatz orbit starting in [1, N_max]}|

We approximate g(k) by enumerating orbits from [1, 10^6] and collecting all distinct prefixes
of length k. The growth ρ := lim sup g(k+1)/g(k) measures the "branching factor" of Ω.

NEW CONJECTURE (iter 420 framework): ρ < 2. Equivalently, the Collatz subshift is strictly
sparser than the free monoid over odd integers.

Significance: if ρ < 2, the Universal Moment Bound becomes attackable via combinatorial
extremal techniques (Erdős-Selfridge-style on Ω_k).
"""

import sys

N_MAX = 10**6
K_MAX = 30


def odd_part(m: int) -> int:
    """Return the odd part of m (m / 2^v(m))."""
    while m % 2 == 0:
        m //= 2
    return m


def odd_step_prefix(n: int, k_max: int) -> tuple:
    """Return the prefix of distinct odd values visited by Collatz orbit of n, length ≤ k_max."""
    if n < 1:
        return ()
    prefix = []
    m = n
    # First, descend to the first odd value.
    m = odd_part(m) if m > 0 else 0
    if m == 0:
        return ()
    while len(prefix) < k_max and m != 1:
        prefix.append(m)
        # T(m) for odd m is 3m+1, then take odd part.
        m = odd_part(3 * m + 1)
    return tuple(prefix)


def main():
    # For each starting integer in [1, N_MAX], compute the prefix of length up to K_MAX.
    # Collect distinct prefixes for each length.
    prefixes_by_length: dict[int, set] = {k: set() for k in range(1, K_MAX + 1)}

    for n in range(1, N_MAX + 1):
        full_prefix = odd_step_prefix(n, K_MAX)
        for k in range(1, min(len(full_prefix), K_MAX) + 1):
            prefixes_by_length[k].add(full_prefix[:k])

        if n % 100000 == 0:
            print(f"  processed n={n}", file=sys.stderr)

    print(f"# Growth of Collatz subshift Ω, sampled from n ∈ [1, {N_MAX}]")
    print(f"# Each prefix counted once (distinct).")
    print(f"# k  |  g(k)  |  g(k)/g(k-1)  |  log_2(g(k))/k")
    print(f"# {'-'*50}")

    prev = None
    for k in range(1, K_MAX + 1):
        g = len(prefixes_by_length[k])
        if prev is None or prev == 0:
            ratio_str = "—"
        else:
            ratio_str = f"{g/prev:.4f}"
        log_per_k = 0.0
        if g > 0:
            from math import log2
            log_per_k = log2(g) / k
        print(f"{k:4d}  {g:10d}  {ratio_str:>12s}    {log_per_k:.4f}")
        prev = g

    # Estimate ρ = lim sup g(k+1)/g(k) using the last few entries.
    print()
    last_ratios = []
    for k in range(max(1, K_MAX - 5), K_MAX + 1):
        g_prev = len(prefixes_by_length[k - 1]) if k >= 2 else 1
        g = len(prefixes_by_length[k])
        if g_prev > 0:
            last_ratios.append(g / g_prev)
    if last_ratios:
        print(f"Estimated ρ (avg of last 5 ratios): {sum(last_ratios)/len(last_ratios):.4f}")

    # Saturation check: how does coverage at fixed k change as N_MAX increases?
    # (Implicit — we just used one N_MAX, but a doubling experiment could quantify.)


if __name__ == "__main__":
    main()
