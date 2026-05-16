"""Itération 380 : taux empirique de décroissance des orbites longues."""
from math import log, log2
from collatz import total_stopping_time


def main() -> None:
    print(f"{'k':>3} {'N':>10} {'#(σ > 5log²N)':>16} {'fraction':>12} {'-log frac/log²N':>20}")
    for k in [10, 12, 14, 16, 18]:
        N = 1 << k
        threshold = 5 * (log2(N) ** 2)
        exc = 0
        total = 0
        for n in range(N, 2*N):
            total += 1
            ts = total_stopping_time(n, max_steps=20000)
            if ts is not None and ts > threshold:
                exc += 1
        frac = exc / total if total else 0
        if frac > 0 and N > 1:
            ratio = -log(frac) / (log2(N) ** 2)
        else:
            ratio = float("inf") if frac == 0 else 0
        print(f"{k:>3} {N:>10} {exc:>16} {frac:>12.4%} {ratio:>20.5f}")


if __name__ == "__main__":
    main()
