"""Parallel search for max Σ_n and max R(n) on large ranges."""

from multiprocessing import Pool, cpu_count
from fractions import Fraction


def compute_max_R_Sigma_chunk(args):
    start, end = args
    max_R = (-1, 0.0)
    max_S = (-1, 0.0)
    for n in range(start, end):
        cur = n
        three_pow = 1
        two_pow = 1
        S_num = 0
        S_den = 1
        # Use floats for speed; Fraction only at end if interesting
        S_float = 0.0
        R_max_seen = 0.0
        while cur != 1:
            if cur % 2 == 1:
                S_float += 1.0 / cur
                cur = 3 * cur + 1
                three_pow *= 3
            else:
                cur //= 2
                two_pow *= 2
            correction = cur * two_pow - n * three_pow
            if correction > 0:
                r = correction / (n * three_pow)
                if r > R_max_seen:
                    R_max_seen = r
        if R_max_seen > max_R[1]:
            max_R = (n, R_max_seen)
        if S_float > max_S[1]:
            max_S = (n, S_float)
    return max_R, max_S


def main():
    N = 1_000_000
    chunk_size = 10_000
    chunks = [(i, min(i + chunk_size, N + 1)) for i in range(1, N + 1, chunk_size)]
    print(f"Scanning [1, {N}] with {len(chunks)} chunks on {cpu_count()} cores...")
    with Pool(cpu_count()) as pool:
        results = pool.map(compute_max_R_Sigma_chunk, chunks)
    global_max_R = max(r[0] for r in results), 0.0
    global_max_S = -1, 0.0
    for max_R, max_S in results:
        if max_R[1] > global_max_R[1]:
            global_max_R = max_R
        if max_S[1] > global_max_S[1]:
            global_max_S = max_S
    print(f"Max R on [1, {N}]: n={global_max_R[0]}, R={global_max_R[1]:.10f}")
    print(f"Max Σ on [1, {N}]: n={global_max_S[0]}, Σ={global_max_S[1]:.10f}")


if __name__ == "__main__":
    main()
