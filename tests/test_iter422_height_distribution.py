"""
Iter 422 — Distribution of the orbital height h_n = log(1+R(n)) across n.

For each n ≤ N_MAX with terminating orbit:
  h(n) := log(1+R(n,σ)) = Σ_{m odd in orbit} log(1+1/(3m))

We compute h(n) using exact rational arithmetic via the product identity,
then take the real log of the result. Goal:
- Find the top 20 champions (largest h).
- Histogram of h distribution.
- Empirical bound max h ≤ ? (UMB target: < log(4/3) ≈ 0.288).

Output goes to stdout (unbuffered).
"""

import sys
import math
from fractions import Fraction


def odd_part(m: int) -> int:
    while m % 2 == 0:
        m //= 2
    return m


def orbital_product_and_height(n: int) -> tuple[Fraction, float, list[int]]:
    """Compute 1+R(n) as exact Fraction by following the orbit and tracking odd values.
    Returns (1+R, log(1+R), list_of_odd_values_visited)."""
    if n < 1:
        return Fraction(1), 0.0, []
    odds = []
    m = n
    P = Fraction(1)
    # Walk forward in compressed form (combine even and odd).
    # When m is odd, multiply 1+1/(3m), then go to odd_part(3m+1).
    while m != 1:
        if m % 2 == 1:
            odds.append(m)
            P *= Fraction(3 * m + 1, 3 * m)
            m = 3 * m + 1
        else:
            m //= 2
    return P, math.log(float(P)), odds


def main():
    N_MAX = 1_000_000
    print(f"# Iter 422 — Orbital height distribution on [1, {N_MAX}]", flush=True)
    print(f"# h(n) := log(1+R(n,σ)) = log(orbital product)", flush=True)

    heights = []
    # Histogram bins (granularity 0.01)
    BINS = 30
    bin_count = [0] * BINS

    max_h = -1.0
    champions = []  # list of (h, n)

    for n in range(1, N_MAX + 1):
        _, h, _ = orbital_product_and_height(n)
        heights.append(h)
        bin_idx = min(int(h * 100), BINS - 1)
        bin_count[bin_idx] += 1

        # Keep top 20 champions
        if len(champions) < 20:
            champions.append((h, n))
            champions.sort(reverse=True)
        elif h > champions[-1][0]:
            champions[-1] = (h, n)
            champions.sort(reverse=True)

        if h > max_h:
            max_h = h

        if n % 100000 == 0:
            print(f"  processed n={n}, current max h = {max_h:.6f}", file=sys.stderr, flush=True)

    print()
    print(f"# Top 20 champions (largest h(n)):", flush=True)
    print(f"# {'rank':>4} {'n':>10} {'h(n)':>12} {'R(n)':>12}", flush=True)
    for i, (h, n) in enumerate(champions):
        R = math.exp(h) - 1
        print(f"  {i+1:>4} {n:>10} {h:>12.7f} {R:>12.7f}")

    print(flush=True)
    print(f"# Histogram of h(n) (bin width 0.01)", flush=True)
    print(f"# {'h range':>15} {'count':>10} {'cdf':>10}", flush=True)
    cum = 0
    total = sum(bin_count)
    for i, c in enumerate(bin_count):
        cum += c
        if c > 0:
            lo = i * 0.01
            hi = (i + 1) * 0.01
            cdf = cum / total
            print(f"  [{lo:.2f}, {hi:.2f}] {c:>10d} {cdf:>10.6f}")

    print()
    # Estimate the tail
    sorted_h = sorted(heights, reverse=True)
    print(f"# Tail (top 1000 largest h, every 100th):", flush=True)
    for i in range(0, 1000, 100):
        if i < len(sorted_h):
            print(f"  rank {i+1:>5}: h = {sorted_h[i]:.7f}")

    print(flush=True)
    print(f"# Summary:", flush=True)
    print(f"#   max h = {max_h:.7f}  (champion n = {champions[0][1]})", flush=True)
    print(f"#   conjectured bound: max h < log(4/3) = 0.2877  ({'✓ holds' if max_h < math.log(4/3) else '✗ violated'})", flush=True)
    print(f"#   margin: {math.log(4/3) - max_h:.7f}  ({100 * (math.log(4/3) - max_h) / math.log(4/3):.2f}%)", flush=True)


if __name__ == "__main__":
    main()
