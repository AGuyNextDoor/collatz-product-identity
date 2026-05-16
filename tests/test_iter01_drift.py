"""Test itération 01 : drift logarithmique empirique."""
from math import log2
from collatz import T2


def compressed_orbit_stats(n: int) -> tuple[int, int, float]:
    """Renvoie (nb_steps, nb_odd, drift_total = log2(1)-log2(n))."""
    start = n
    odd = 0
    steps = 0
    while n != 1:
        if n % 2 == 1:
            odd += 1
        n = T2(n)
        steps += 1
    return steps, odd, log2(1) - log2(start)


def main() -> None:
    N = 100_000
    total_steps = 0
    total_odd = 0
    sum_drift = 0.0
    for n in range(2, N + 1):
        s, o, d = compressed_orbit_stats(n)
        total_steps += s
        total_odd += o
        sum_drift += d
    odd_frac = total_odd / total_steps
    mean_drift_per_step = sum_drift / total_steps
    print(f"N = {N}")
    print(f"frac(impair) empirique sur orbites    = {odd_frac:.5f}  (attendu ~0.5)")
    print(f"E[Δ log2] empirique par étape         = {mean_drift_per_step:.5f}  (heuristique ~ -0.2075)")


if __name__ == "__main__":
    main()
