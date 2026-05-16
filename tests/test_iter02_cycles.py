"""Itération 02 : meilleures approximations de log2(3) par fractions continues
et taille du gap |2^E - 3^k| en fonction de la longueur."""
from fractions import Fraction
from math import log, log2


def continued_fraction(x: float, n_terms: int = 25) -> list[int]:
    a = []
    for _ in range(n_terms):
        i = int(x)
        a.append(i)
        frac = x - i
        if frac < 1e-18:
            break
        x = 1 / frac
    return a


def convergents(a: list[int]) -> list[tuple[int, int]]:
    h0, h1 = 1, a[0]
    k0, k1 = 0, 1
    out = [(h1, k1)]
    for ai in a[1:]:
        h2 = ai * h1 + h0
        k2 = ai * k1 + k0
        out.append((h2, k2))
        h0, h1 = h1, h2
        k0, k1 = k1, k2
    return out


def main() -> None:
    import sys
    sys.set_int_max_str_digits(100_000)
    cf = continued_fraction(log2(3))
    conv = convergents(cf)
    print(f"CF(log2 3) = {cf[:12]}...")
    print(f"\n{'E':>6} {'k':>5} {'E/k':>14} {'log10|2^E-3^k|':>16} {'log10(min(2^E,3^k))':>22}")
    for E, k in conv[:14]:
        if E < 1 or k < 1:
            continue
        diff = abs(2 ** E - 3 ** k)
        log_diff = log(diff) / log(10) if diff > 0 else float("-inf")
        log_min = min(E * log2(2), k * log2(3)) * log(2) / log(10)
        print(f"{E:>6} {k:>5} {E/k:>14.10f} {log_diff:>16.3f} {log_min:>22.3f}")

    print("\nObservation : |2^E - 3^k| reste *énorme* en valeur absolue.")
    print("Pour la borne de cycle, ce qui compte est le ratio |2^E - 3^k| / 2^E.")
    print("\nPar Rhin (1987) : |E·log 2 - k·log 3| > C·max(E,k)^{-13.3}")
    print("⇒ |2^E - 3^k| / 2^E > C'·max(E,k)^{-13.3}")
    print("⇒ a_min = R/(2^E - 3^k) >= (2^E/k)/(2^E·max(E,k)^{-13.3}) = max(E,k)^{13.3}/k")
    print("Avec k > 10^9 (Simons-de Weger), a_min > 10^{~120}, hors plage vérifiée 2^68 ≈ 3·10^20.")
    print("Cela exclut les cycles courts, mais pas les cycles arbitrairement longs.")


if __name__ == "__main__":
    main()
