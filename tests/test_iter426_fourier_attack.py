"""
Iter 426 — Fourier / character-sum attack on Conjecture 425.1.

For each orbit, we compute the character sum
  S_n := Σ_i χ(w_i) = Σ_i e^{2πi w_i / 3}
where w_i ∈ {1, 2} is the 3-adic word.

If w_i equidistributes (1/3, 2/3), then |S_n| should be O(√L) (CLT bound).
If concentration is uniform, |S_n| should be O(√L) for ALL n, not just μ-a.e.

We compute |S_n|/√L across orbits and check it stays bounded.

Theoretical: for iid Bernoulli(2/3) variables taking values in cube-roots-of-unity,
|S_n|/√L converges in distribution to a complex Gaussian with variance ≤ 1.
"""

import cmath
import math
import sys
from collections import Counter


def odd_part_with_v(m: int) -> tuple[int, int]:
    v = 0
    while m % 2 == 0:
        m //= 2
        v += 1
    return m, v


def orbit_3adic_word(n: int) -> list[int]:
    if n < 1:
        return []
    m, _ = odd_part_with_v(n)
    ws = []
    while m != 1:
        if m % 3 != 0:
            ws.append(m % 3)
        next_val, _ = odd_part_with_v(3 * m + 1)
        m = next_val
    return ws


def character_sum(ws: list[int]) -> complex:
    """χ(w) = e^{2πi w / 3}. Note χ(1) + χ(2) = e^{2πi/3} + e^{4πi/3} = -1.
    Expected mean: P(1) χ(1) + P(2) χ(2) = (1/3) e^{2πi/3} + (2/3) e^{4πi/3}.
    Under equidistribution, the recentered sum S_n - L·μ should be O(√L)."""
    if not ws:
        return 0+0j
    return sum(cmath.exp(2j * math.pi * w / 3) for w in ws)


def main():
    N_MAX = 1_000_000
    mu = (1/3) * cmath.exp(2j * math.pi / 3) + (2/3) * cmath.exp(4j * math.pi / 3)
    print(f"# Iter 426 — Fourier-based test of Conjecture 425.1 on [1, {N_MAX}]")
    print(f"# Expected per-step character mean μ = {mu}")
    print(f"# |μ| = {abs(mu):.6f}")
    print()

    # Stats
    max_normalized = 0.0
    max_n = 0
    max_L = 0

    by_length_max = {}  # L -> max |S_n - L*μ|/√L

    sample_count = 0
    for n in range(1, N_MAX + 1, 2):
        if n % 3 == 0:
            continue
        ws = orbit_3adic_word(n)
        L = len(ws)
        if L < 10:
            continue
        S = character_sum(ws)
        recentered = abs(S - L * mu)
        normalized = recentered / math.sqrt(L)

        bucket = (L // 10) * 10
        if bucket not in by_length_max or normalized > by_length_max[bucket][0]:
            by_length_max[bucket] = (normalized, n, recentered, L)

        if normalized > max_normalized:
            max_normalized = normalized
            max_n = n
            max_L = L

        sample_count += 1
        if n % 200001 == 1:
            print(f"  processed n up to {n}, current max |S-Lμ|/√L = {max_normalized:.4f}",
                  file=sys.stderr, flush=True)

    print(f"# Sample: {sample_count} orbits")
    print()
    print(f"# Global max |S_n - L·μ| / √L  =  {max_normalized:.4f}")
    print(f"#   attained at n = {max_n}, L = {max_L}")
    print()
    print(f"# Max |S - Lμ|/√L by orbit length bucket:")
    print(f"#   {'L bucket':>10} {'max ratio':>10} {'n':>10} {'|S-Lμ|':>10}")
    for L in sorted(by_length_max.keys()):
        ratio, n, recentered, L_actual = by_length_max[L]
        print(f"  {L:>10} {ratio:>10.4f} {n:>10d} {recentered:>10.4f}")
    print()
    print("# Interpretation:")
    print("# If the ratio is bounded by a constant K, then the character sum")
    print("# concentrates at the CLT rate, and Conjecture 425.1 holds.")
    print("# Empirical K observed = " + f"{max_normalized:.4f}")


if __name__ == "__main__":
    main()
