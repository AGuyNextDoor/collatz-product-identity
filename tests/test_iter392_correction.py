"""Itération 392 : conjecture du correction ratio.

Pour T (non comprimé), à chaque pas t :
  collatzSeq(n, t) · 2^ν₂(n,t) = n · 3^ν₃(n,t) + correction(n, t)

Conjecture : correction(n, t) / 3^ν₃(n, t) reste borné par O(n) sur toute l'orbite.

Test empirique : computer max_t [correction / 3^ν₃] et vérifier qu'il est borné.
"""
from collatz import T
from math import log


def trace_orbit(n: int, max_steps: int = 5000):
    """Retourne la liste des (cur, nu2, nu3) au cours de l'orbite."""
    trace = [(n, 0, 0)]
    cur = n
    nu2 = nu3 = 0
    while cur != 1 and len(trace) < max_steps:
        if cur % 2 == 0:
            cur //= 2
            nu2 += 1
        else:
            cur = 3 * cur + 1
            nu3 += 1
        trace.append((cur, nu2, nu3))
    return trace


def correction(n: int, trace: list) -> list:
    """correction(n, t) = collatzSeq(n,t) · 2^nu2(t) - n · 3^nu3(t)
    Si collatzSeq atteint 1, alors à la fin correction = 2^nu2_final - n·3^nu3_final.
    """
    corrections = []
    for cur, nu2, nu3 in trace:
        c = cur * (2 ** nu2) - n * (3 ** nu3)
        corrections.append(c)
    return corrections


def main() -> None:
    print(f"{'n':>10} {'max ratio':>20} {'max ratio / n':>15} {'orbite max':>15}")
    for n in [27, 97, 871, 6171, 27114424]:
        trace = trace_orbit(n, max_steps=5000)
        corr = correction(n, trace)
        # max ratio = max_t correction(t) / 3^nu3(t)
        max_ratio = 0
        for c, (_, _, nu3) in zip(corr, trace):
            if 3**nu3 > 0:
                r = c / (3**nu3)
                if r > max_ratio:
                    max_ratio = r
        orbit_max = max(cur for cur, _, _ in trace)
        print(f"{n:>10} {max_ratio:>20.4f} {max_ratio/n:>15.4f} {orbit_max:>15}")


if __name__ == "__main__":
    main()
