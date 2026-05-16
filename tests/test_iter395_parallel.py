"""Itération 395 : test parallèle de Conjecture 394.1 jusqu'à n = 10^8."""
from multiprocessing import Pool
import time


def max_ratio_one(n: int) -> tuple[int, float]:
    """Renvoie (n, max ratio) pour cet entier."""
    cur = n
    max_r = 0.0
    three_pow = 1
    two_pow = 1
    while cur != 1:
        c = cur * two_pow - n * three_pow
        if c > 0:
            r = c / three_pow / n
            if r > max_r:
                max_r = r
        if cur % 2 == 0:
            cur //= 2
            two_pow *= 2
        else:
            cur = 3 * cur + 1
            three_pow *= 3
        # safety
        if two_pow > 10**50:  # excessive
            break
    return (n, max_r)


def main() -> None:
    print(f"Test parallèle sur n ∈ [1, 10^7]")
    start = time.time()
    with Pool(16) as pool:
        results = pool.map(max_ratio_one, range(1, 10_000_001), chunksize=10000)
    elapsed = time.time() - start
    # find max
    max_n, max_r = max(results, key=lambda x: x[1])
    print(f"  Max ratio = {max_r:.6f} atteint en n = {max_n}")
    print(f"  Temps : {elapsed:.1f}s")
    # top 5
    top = sorted(results, key=lambda x: -x[1])[:5]
    print(f"\nTop 5 :")
    for n, r in top:
        print(f"  n = {n:>10}, ratio = {r:.6f}")


if __name__ == "__main__":
    main()
