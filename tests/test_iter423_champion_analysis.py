"""
Iter 423 — Structural analysis of Collatz champion n = 993.

Goal: characterize what makes 993 = 3 · 331 extremal for the orbital height h_n.

Approach:
- Compute the full odd-orbit of 993.
- Compare with other "high-h" representatives (993, 3531, 6171, 871, 27, 97, ...).
- Look at:
  * Prime factorization patterns of orbit values.
  * 2-adic / 3-adic patterns of v_2(3m+1) along the orbit.
  * Number of small odd primes visited.
  * The first odd value reached and its size.

Key empirical fact (iter 416-422): h(993) = 0.2256541, exact champion.
Conjecture (open question #7 from iter 420): is there an algebraic
characterization of 993?
"""

import math
from fractions import Fraction


def odd_part(m: int) -> int:
    while m % 2 == 0:
        m //= 2
    return m


def v2(m: int) -> int:
    """2-adic valuation."""
    if m == 0:
        return 10**9  # ∞ proxy
    k = 0
    while m % 2 == 0:
        m //= 2
        k += 1
    return k


def odd_orbit(n: int) -> list[int]:
    """Return list of odd values visited from n (including initial odd part)."""
    if n < 1:
        return []
    m = odd_part(n)
    orbit = []
    while m != 1:
        orbit.append(m)
        m = odd_part(3 * m + 1)
    return orbit


def factorize(n: int) -> list[int]:
    """Trial-division factorization."""
    factors = []
    d = 2
    while d * d <= n:
        while n % d == 0:
            factors.append(d)
            n //= d
        d += 1
    if n > 1:
        factors.append(n)
    return factors


def h_and_sigma(n: int) -> tuple[float, float, int]:
    """Return (h(n), Σ_n, ν_3(n))."""
    orbit = odd_orbit(n)
    sigma = sum(Fraction(1, m) for m in orbit)
    log_prod = sum(math.log(1 + 1.0 / (3 * m)) for m in orbit)
    return log_prod, float(sigma), len(orbit)


def analyze(n: int):
    print(f"\n{'='*70}")
    print(f"n = {n}")
    print(f"factorization: {factorize(n)}")
    print(f"{'='*70}")
    orbit = odd_orbit(n)
    h, sigma, nu3 = h_and_sigma(n)
    print(f"orbit length (odd steps ν_3): {nu3}")
    print(f"h(n) = log(1+R) = {h:.7f}")
    print(f"Σ_n = sum 1/m_i  = {sigma:.7f}")
    print(f"3·R bracket    : {3 * (math.exp(h) - 1):.7f}")
    print()
    print(f"Odd values visited (in orbit order):")
    for i, m in enumerate(orbit):
        fact = factorize(m)
        v2_next = v2(3 * m + 1)
        print(f"  {i:3d}  m={m:6d}  v_2(3m+1)={v2_next}  factors={fact}")
    print()
    # Smallest odd value visited
    m_min = min(orbit)
    m_max = max(orbit)
    print(f"smallest odd in orbit: {m_min} ({factorize(m_min)})")
    print(f"largest odd in orbit:  {m_max} ({factorize(m_max)})")
    # Distinct small odd primes visited
    small_primes = [3, 5, 7, 11, 13, 17, 19, 23, 29, 31]
    visited_small = sorted(set(p for p in small_primes if p in orbit))
    print(f"small primes (≤31) directly visited: {visited_small}")
    # Σ truncated to small primes
    small_contrib = sum(1.0 / m for m in orbit if m <= 100)
    print(f"Σ truncated to m ≤ 100: {small_contrib:.6f}")
    print(f"  (fraction of total Σ: {small_contrib/sigma:.2%})")


def main():
    # Champions identified in iter 422
    champions = [993, 3531, 6171, 871, 7, 27, 97, 871]
    seen = set()
    for n in champions:
        if n not in seen:
            analyze(n)
            seen.add(n)

    print(f"\n{'='*70}")
    print(f"COMPARATIVE SUMMARY")
    print(f"{'='*70}")
    print(f"{'n':>8} {'h':>10} {'Σ':>10} {'ν_3':>5} {'m_min':>8} {'m_max':>8} {'factors':>20}")
    for n in sorted(seen):
        h, sigma, nu3 = h_and_sigma(n)
        orbit = odd_orbit(n)
        if orbit:
            print(f"{n:>8} {h:>10.6f} {sigma:>10.6f} {nu3:>5d} {min(orbit):>8d} {max(orbit):>8d} {str(factorize(n)):>20}")


if __name__ == "__main__":
    main()
