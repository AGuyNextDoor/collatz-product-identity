"""Itération 399 : pire exposant c sur n ∈ [1, 10^7]."""
from math import log
from multiprocessing import Pool


def max_orbit_exp(n: int) -> tuple[int, float, int]:
    """Renvoie (n, log(max_orbit)/log(n), max_orbit)."""
    if n < 2:
        return (n, 0.0, n)
    cur = n
    m = n
    for _ in range(50000):
        if cur == 1:
            break
        if cur % 2 == 0:
            cur //= 2
        else:
            cur = 3 * cur + 1
        if cur > m:
            m = cur
    return (n, log(m) / log(n), m)


def main() -> None:
    print("Pire exposant log(max_orbit)/log(n) sur n ∈ [2, 10^7]")
    with Pool(16) as pool:
        results = pool.map(max_orbit_exp, range(2, 10_000_001), chunksize=10000)
    # top 5
    top = sorted(results, key=lambda x: -x[1])[:5]
    print("\nTop 5 exposants :")
    for n, e, m in top:
        print(f"  n = {n:>10}, exp = {e:.4f}, max_orbit = {m}")
    # average exponent
    avg = sum(r[1] for r in results) / len(results)
    print(f"\nMoyenne exposant : {avg:.4f}")
    # count > 2
    n_above_2 = sum(1 for r in results if r[1] > 2.0)
    print(f"Nombre avec exp > 2 : {n_above_2}")
    n_above_2_5 = sum(1 for r in results if r[1] > 2.5)
    print(f"Nombre avec exp > 2.5 : {n_above_2_5}")


if __name__ == "__main__":
    main()
