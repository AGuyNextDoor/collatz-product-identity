"""Itération 15 : ratio E/J le long des orbites longues."""
from collatz import T


def orbit_stats(n: int, cap: int = 100_000) -> tuple[int, int]:
    J = 0  # nombre de pas impairs
    E = 0  # nombre de pas pairs
    while n != 1 and J + E < cap:
        if n & 1:
            J += 1
            n = 3 * n + 1
        else:
            E += 1
            n //= 2
    return E, J


def main() -> None:
    log3_log2 = 1.58496250072
    print(f"Ratio E/J attendu sur orbites convergentes : ~{log3_log2:.4f}")
    print(f"{'n':>10} {'E':>8} {'J':>6} {'E/J':>8} {'écart à log3/log2':>20}")
    for n in [27, 97, 871, 6171, 27114424, 670617279, 9780657630]:
        E, J = orbit_stats(n)
        ratio = E / J if J > 0 else float("nan")
        print(f"{n:>10} {E:>8} {J:>6} {ratio:>8.4f} {ratio - log3_log2:>+20.4f}")

    # Statistique globale sur les "grands sigma"
    print("\nDistribution sur les n avec σ(n) > 300 (n ≤ 10⁶) :")
    long_orbits = []
    for n in range(2, 1_000_001):
        E, J = orbit_stats(n)
        if E + J > 300:
            long_orbits.append((n, E, J))
    if long_orbits:
        ratios = [E / J for _, E, J in long_orbits if J > 0]
        avg = sum(ratios) / len(ratios)
        print(f"  count = {len(long_orbits)}, ratio moyen E/J = {avg:.4f}")
        print(f"  min E/J = {min(ratios):.4f}, max E/J = {max(ratios):.4f}")


if __name__ == "__main__":
    main()
