"""Itération 14 : exploration du sous-problème (D) — pas d'orbite divergente."""
from math import log2
from collatz import T


def orbit_max_and_length(n: int, cap: int = 1_000_000) -> tuple[int, int]:
    m = n
    length = 0
    while n != 1 and length < cap:
        n = T(n)
        if n > m:
            m = n
        length += 1
    return m, length


def main() -> None:
    N = 100_000
    sup_ratio = 0.0
    sup_n = 0
    for n in range(2, N + 1):
        mx, _ = orbit_max_and_length(n)
        ratio = log2(mx) / log2(n) if n > 1 else 0
        if ratio > sup_ratio:
            sup_ratio = ratio
            sup_n = n
    print(f"sup_{{n ≤ {N}}} log2(orbit_max(n))/log2(n) = {sup_ratio:.4f}, atteint en n={sup_n}")
    print("Si cette borne reste bornée pour tout N, c'est cohérent avec 'pas de divergence'.")
    print("Conjecture (Roosendaal) : log2(orbit_max(n)) ≤ c · log2(n) avec c ≈ 2.0.")
    print("Pour n=27, log2(9232)/log2(27) ≈ 2.77 — c'est le record connu.")


if __name__ == "__main__":
    main()
