"""Itération 232 : descente symbolique parallélisée pour k=26.

Utilise multiprocessing pour exploiter les cores du M4 Max (16 cores).
"""
import sys
sys.path.insert(0, "tests")
from fractions import Fraction
from multiprocessing import Pool
import time


def symbolic_descent_one(args: tuple[int, int, int]) -> int | None:
    """Vérifie un résidu : renvoie j si descente prouvable, sinon None."""
    r, mod, max_steps = args
    a = Fraction(mod)
    b = Fraction(r)
    for j in range(1, max_steps + 1):
        if a.denominator != 1 or b.denominator != 1:
            return None
        a_int, b_int = int(a), int(b)
        if a_int % 2 == 0:
            parity = b_int % 2
        else:
            return None
        if parity == 0:
            a = a / 2
            b = b / 2
        else:
            a = 3 * a / 2
            b = (3 * b + 1) / 2

        q_min = 1 if r == 0 else 0
        if a < mod:
            lhs = a * q_min + b
            rhs = mod * q_min + r if r > 0 else mod
            if lhs < rhs:
                return j
    return None


def parallel_descent(k: int, max_steps: int = 600, n_workers: int = 16) -> tuple[int, int]:
    mod = 1 << k
    args_list = [(r, mod, max_steps) for r in range(mod)]
    with Pool(n_workers) as pool:
        results = pool.map(symbolic_descent_one, args_list, chunksize=1024)
    proven = sum(1 for r in results if r is not None)
    return proven, mod


def main() -> None:
    print(f"{'k':>3} {'mod':>12} {'prouvé':>12} {'fraction':>14} {'temps':>10}")
    for k in [22, 24, 26]:
        start = time.time()
        proven, total = parallel_descent(k)
        elapsed = time.time() - start
        print(f"{k:>3} {total:>12} {proven:>12} {proven/total:>14.6%} {elapsed:>8.1f}s")


if __name__ == "__main__":
    main()
