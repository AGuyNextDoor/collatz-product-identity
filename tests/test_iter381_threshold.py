"""Itération 381 : trouver le bon seuil pour observer décroissance."""
from math import log, log2
from collatz import total_stopping_time


def main() -> None:
    # Pour différents seuils c, comptons #{n : σ(n) > c·log²N}
    for c in [1.0, 1.5, 2.0, 2.5, 3.0]:
        print(f"\n=== Seuil c = {c} (σ > {c}·log²N) ===")
        print(f"{'k':>3} {'N':>10} {'exc':>10} {'frac':>12} {'-log frac/log²N':>20}")
        for k in [10, 12, 14, 16, 18]:
            N = 1 << k
            threshold = c * (log2(N) ** 2)
            exc = 0
            for n in range(N, 2*N):
                ts = total_stopping_time(n, max_steps=20000)
                if ts is not None and ts > threshold:
                    exc += 1
            frac = exc / N
            if frac > 0:
                ratio = -log(frac) / (log2(N) ** 2)
            else:
                ratio = float("inf")
            print(f"{k:>3} {N:>10} {exc:>10} {frac:>12.6%} {ratio:>20.5f}")


if __name__ == "__main__":
    main()
