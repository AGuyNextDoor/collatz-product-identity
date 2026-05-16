"""Itération 383 : tester σ(n) vs c·log(n) pour différents c."""
from math import log, log2
from collatz import total_stopping_time


def main() -> None:
    for c in [10, 15, 20, 30, 50]:
        print(f"\n=== Seuil c = {c} (σ > {c}·log₂(n)) ===")
        print(f"{'k':>3} {'N':>10} {'exc':>10} {'frac':>14}")
        for k in [10, 12, 14, 16, 18]:
            N = 1 << k
            exc = 0
            for n in range(N, 2*N):
                ts = total_stopping_time(n, max_steps=20000)
                if ts is not None and ts > c * log2(n):
                    exc += 1
            frac = exc / N
            print(f"{k:>3} {N:>10} {exc:>10} {frac:>14.6%}")


if __name__ == "__main__":
    main()
