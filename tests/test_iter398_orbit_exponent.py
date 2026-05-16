"""Itération 398 : exposant empirique c dans max_orbit(n) ≤ K · n^c."""
from math import log


def max_orbit(n: int, cap: int = 100000) -> int:
    """Retourne le max atteint par l'orbite de n."""
    cur = n
    m = n
    for _ in range(cap):
        if cur == 1:
            return m
        if cur % 2 == 0:
            cur //= 2
        else:
            cur = 3 * cur + 1
        if cur > m:
            m = cur
    return m


def main() -> None:
    # Find max log(max_orbit) / log(n) over n in various ranges
    print(f"{'k':>3} {'N':>10} {'max log-ratio':>18} {'max-arg n':>12} {'orbit_max':>15}")
    for k in [10, 14, 18, 22, 26]:
        N = 1 << k
        best_ratio = 0
        best_n = 0
        best_mx = 0
        # sample 10000 points around N
        sample_size = min(10000, N // 2)
        for n in range(N, N + sample_size):
            if n < 2:
                continue
            mx = max_orbit(n)
            if mx > 1 and n > 1:
                r = log(mx) / log(n)
                if r > best_ratio:
                    best_ratio = r
                    best_n = n
                    best_mx = mx
        print(f"{k:>3} {N:>10} {best_ratio:>18.4f} {best_n:>12} {best_mx:>15}")


if __name__ == "__main__":
    main()
