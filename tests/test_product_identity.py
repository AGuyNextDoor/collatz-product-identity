"""Test of exact product identity:
1 + R(σ) = ∏ (1 + 1/(3 m_i)) over odd-step values m_i.
"""

from fractions import Fraction


def collatz_R_via_orbit(n: int):
    """Compute R(σ) directly via correction definition."""
    cur = n
    nu2 = 0
    nu3 = 0
    two_pow = 1
    three_pow = 1
    R_max = Fraction(0)
    R_terminal = Fraction(0)
    odds = []
    steps = 0
    while cur != 1 and steps < 100000:
        steps += 1
        if cur % 2 == 1:
            odds.append(cur)
            cur = 3 * cur + 1
            nu3 += 1
            three_pow *= 3
        else:
            cur //= 2
            two_pow *= 2
            nu2 += 1
        correction = cur * two_pow - n * three_pow
        R_terminal = Fraction(correction, n * three_pow)
        if R_terminal > R_max:
            R_max = R_terminal
    return R_max, R_terminal, odds


def product_formula(odds):
    """Compute ∏(1 + 1/(3 m_i)) - 1 over odd values."""
    p = Fraction(1)
    for m in odds:
        p *= 1 + Fraction(1, 3 * m)
    return p - 1


def main():
    test_cases = [5, 7, 27, 97, 871, 993, 6171]
    print(f"{'n':>8} {'R_max':>15} {'R_term':>15} {'product-1':>15} {'match?':>8}")
    for n in test_cases:
        R_max, R_term, odds = collatz_R_via_orbit(n)
        prod_minus_1 = product_formula(odds)
        match = prod_minus_1 == R_term
        print(
            f"{n:>8} {float(R_max):>15.10f} {float(R_term):>15.10f} "
            f"{float(prod_minus_1):>15.10f} {'✓' if match else '✗ FAIL':>8}"
        )
        if not match:
            print(f"   R_term={R_term}, product-1={prod_minus_1}")

    print("\n--- Note: R_max and R_term should differ since R is monotone non-decreasing ---")
    print("--- but R_term == product-1 (this is the new identity) ---")


if __name__ == "__main__":
    main()
