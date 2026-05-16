"""Itération 396 : analyse profonde de pourquoi n=993 est champion."""


def trace_full(n: int) -> list[tuple[int, int, int, float]]:
    """Renvoie (cur, ν₂, ν₃, ratio) à chaque pas."""
    cur = n
    nu2 = nu3 = 0
    three_pow = 1
    two_pow = 1
    out = []
    while cur != 1:
        c = cur * two_pow - n * three_pow
        r = c / three_pow / n if c >= 0 else 0
        out.append((cur, nu2, nu3, r))
        if cur % 2 == 0:
            cur //= 2
            nu2 += 1
            two_pow *= 2
        else:
            cur = 3 * cur + 1
            nu3 += 1
            three_pow *= 3
    return out


def main() -> None:
    n = 993
    trace = trace_full(n)
    print(f"Orbite de n={n}: longueur = {len(trace)}")
    # find peak ratio
    peak_idx = max(range(len(trace)), key=lambda i: trace[i][3])
    print(f"Peak ratio = {trace[peak_idx][3]:.6f} at step {peak_idx}")
    print(f"At peak: cur={trace[peak_idx][0]}, ν₂={trace[peak_idx][1]}, ν₃={trace[peak_idx][2]}")
    # show last 20 steps
    print(f"\nDernières 10 étapes :")
    for i in range(max(0, len(trace)-10), len(trace)):
        c, n2, n3, r = trace[i]
        print(f"  step {i}: cur={c}, ν₂={n2}, ν₃={n3}, ratio={r:.6f}")

    # show peak vicinity
    print(f"\nVoisinage du peak (step {peak_idx}):")
    for i in range(max(0, peak_idx-3), min(len(trace), peak_idx+4)):
        c, n2, n3, r = trace[i]
        print(f"  step {i}: cur={c}, ν₂={n2}, ν₃={n3}, ratio={r:.6f}")

    # exact value of peak ratio in fraction terms
    from fractions import Fraction
    cur, n2, n3, _ = trace[peak_idx]
    c_exact = cur * Fraction(2**n2) - n * Fraction(3**n3)
    r_exact = c_exact / (Fraction(3**n3) * n)
    print(f"\nPeak ratio (fraction) : {r_exact} = {float(r_exact):.10f}")
    print(f"  Numérateur : {r_exact.numerator}")
    print(f"  Dénominateur : {r_exact.denominator}")


if __name__ == "__main__":
    main()
