"""Itération 16 : grandes déviations sur le ratio pair/total."""
from collatz import T


def orbit_parity_count(n: int, cap: int = 100_000) -> tuple[int, int]:
    E = 0
    J = 0
    while n != 1 and E + J < cap:
        if n & 1:
            J += 1
            n = 3 * n + 1
        else:
            E += 1
            n //= 2
    return E, J


def main() -> None:
    print(f"{'intervalle':>14} {'count':>6} {'moy(E/(E+J))':>14} {'std':>10}")
    for k in [4, 8, 12, 16, 20]:
        lo, hi = 2 ** k, 2 ** (k + 1)
        ratios = []
        for n in range(lo, min(hi, lo + 5000)):
            E, J = orbit_parity_count(n)
            if E + J > 0:
                ratios.append(E / (E + J))
        avg = sum(ratios) / len(ratios)
        var = sum((r - avg) ** 2 for r in ratios) / len(ratios)
        std = var ** 0.5
        print(f"[2^{k:>2}, 2^{k+1:>2}] {len(ratios):>6} {avg:>14.5f} {std:>10.5f}")
    print("\nDrift théorique : E/(E+J) → log 3 / (log 2 + log 3) ≈ 0.6131")
    print("(C'est-à-dire E/J → log 3 / log 2 ≈ 1.585 — cohérent avec itération 15.)")


if __name__ == "__main__":
    main()
