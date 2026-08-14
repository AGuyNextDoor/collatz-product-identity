"""
Iter 424 — Empirical verification of the Multiplicative Collatz Identity (MCI)
and the p-adic conservation laws derived from it.

MCI (terminating orbit):
  2^ν₂ · ∏_{m ∈ OddOrb(n)} m  =  n · ∏_{m ∈ OddOrb(n)} (3 m + 1).

p-adic conservation (any prime p ≠ 2, 3):
  Σ_i ν_p(m_i)  =  ν_p(n) + Σ_i ν_p(3 m_i + 1).
"""

import sys


def odd_part(m: int) -> int:
    while m % 2 == 0:
        m //= 2
    return m


def v_p(m: int, p: int) -> int:
    """p-adic valuation."""
    if m == 0:
        return 10**9
    k = 0
    while m % p == 0:
        m //= p
        k += 1
    return k


def odd_orbit_and_nu2(n: int) -> tuple[list[int], int]:
    """Return (list of odd values visited, total ν₂)."""
    if n < 1:
        return [], 0
    orbit = []
    nu2 = 0
    m = n
    # Initial halving if even.
    while m % 2 == 0:
        m //= 2
        nu2 += 1
    while m != 1:
        orbit.append(m)
        # T(m) = 3m+1, then halve.
        x = 3 * m + 1
        while x % 2 == 0:
            x //= 2
            nu2 += 1
        m = x
    return orbit, nu2


def check_mci(n: int) -> tuple[bool, dict]:
    """Check Multiplicative Collatz Identity for n. Return (passes, details)."""
    if n < 1:
        return True, {}
    orbit, nu2 = odd_orbit_and_nu2(n)
    if not orbit:
        # n is a power of 2; trivial case.
        return True, {"n": n, "trivial": True}

    prod_m = 1
    for m in orbit:
        prod_m *= m
    prod_3m1 = 1
    for m in orbit:
        prod_3m1 *= (3 * m + 1)

    lhs = (2 ** nu2) * prod_m
    rhs = odd_part(n) * prod_3m1  # n's odd part = first odd in orbit
    # Actually n itself, not odd_part. Let me re-check.
    # The identity: 2^ν₂(n) · prod = n · prod_lifts. Where ν₂(n,σ) counts ALL even halvings.
    # For n = 2^k · m_0 (m_0 odd), the orbit starts with k halvings (just halving n down to m_0),
    # then the standard orbit. Total ν₂ includes those initial k. So 2^ν₂ = 2^k · 2^ν₂(m_0).
    # And n = 2^k · m_0. So 2^ν₂ / n = 2^ν₂(m_0) / m_0. The identity holds for both n and m_0.
    rhs_n = n * prod_3m1
    passes = (lhs == rhs_n)
    return passes, {
        "n": n,
        "nu2": nu2,
        "len_orbit": len(orbit),
        "lhs": lhs,
        "rhs_n": rhs_n,
        "lhs/rhs": lhs / rhs_n if rhs_n != 0 else None,
        "match": passes,
    }


def check_p_conservation(n: int, primes: list[int]) -> dict:
    """For each prime p, check that Σ ν_p(m_i) = ν_p(n) + Σ ν_p(3 m_i + 1)."""
    orbit, _ = odd_orbit_and_nu2(n)
    results = {}
    for p in primes:
        sum_left = sum(v_p(m, p) for m in orbit)
        sum_right = v_p(n, p) + sum(v_p(3 * m + 1, p) for m in orbit)
        results[p] = (sum_left, sum_right, sum_left == sum_right)
    return results


def main():
    print("# Iter 424 — Empirical verification of Multiplicative Collatz Identity")
    print()

    test_cases = [7, 27, 97, 871, 993, 3531, 6171, 100003, 999983]
    for n in test_cases:
        passes, details = check_mci(n)
        status = "✓" if passes else "✗"
        if "trivial" in details:
            print(f"  n = {n:>7}: trivial (power of 2 prefix) {status}")
        else:
            print(f"  n = {n:>7}: ν₂={details['nu2']:>3}, orbit len = {details['len_orbit']:>3}, "
                  f"LHS = RHS (mod equality): {details['match']} {status}")

    print()
    print("# p-adic conservation law: Σ ν_p(m_i) = ν_p(n) + Σ ν_p(3 m_i + 1)")
    print()
    primes = [5, 7, 11, 13, 17, 19, 23, 29]
    for n in [993, 3531, 27, 7]:
        print(f"\nn = {n}:")
        results = check_p_conservation(n, primes)
        print(f"  {'p':>4}  {'Σν_p(m_i)':>12}  {'ν_p(n) + Σν_p(3m+1)':>22}  {'match':>8}")
        for p, (left, right, m) in results.items():
            print(f"  {p:>4}  {left:>12d}  {right:>22d}  {'✓' if m else '✗':>8}")

    print()
    print("# Interpretation: the p-adic balance holds for every Collatz orbit.")
    print("# This is a STRONG constraint on which integer sequences can be orbits.")
    print("# Combined with size constraints (m_i grows or shrinks), it limits")
    print("# the structure of orbits in a way not yet fully exploited.")


if __name__ == "__main__":
    main()
