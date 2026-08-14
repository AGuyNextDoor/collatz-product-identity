"""
Iter 423 — Push empirical UMB scan from 10^6 to 10^7 (10M).

Goal: confirm that the champion 993 (h = 0.2256541) is not beaten by any
n in [10^6, 10^7]. Uses parallel multiprocessing on M4 Max (16 cores).

We use the scale invariance h(2n) = h(n) (Lean theorem `R_ratio_two_mul`,
iter 422) to restrict to odd n only — halves the work.
"""

import math
import sys
from multiprocessing import Pool, cpu_count


def odd_part(m: int) -> int:
    while m % 2 == 0:
        m //= 2
    return m


def h_of(n: int) -> tuple[int, float]:
    """Return (n, h(n)) where h(n) = log(1+R(n,σ))."""
    if n < 1:
        return (n, 0.0)
    m = odd_part(n)
    h = 0.0
    while m != 1:
        h += math.log1p(1.0 / (3.0 * m))
        m = odd_part(3 * m + 1)
    return (n, h)


# Threshold to beat: h(993) = 0.225654...
THRESHOLD = 0.22566


def worker(chunk: tuple[int, int]) -> tuple[int, float, list[tuple[int, float]]]:
    """Process chunk [start, end] of ODD integers. Return (count, max_h, exceedances)."""
    start, end = chunk
    if start % 2 == 0:
        start += 1
    local_max = -1.0
    local_max_n = -1
    exceedances = []
    count = 0
    for n in range(start, end + 1, 2):
        _, h = h_of(n)
        count += 1
        if h > local_max:
            local_max = h
            local_max_n = n
        if h > THRESHOLD:
            exceedances.append((n, h))
    return (count, local_max, [(local_max_n, local_max)] + exceedances)


def main():
    LO = 10**6 + 1  # start after iter 422 range
    HI = 10**7

    n_workers = cpu_count()
    print(f"# Iter 423 — UMB scan [{LO}, {HI}]; threshold h > {THRESHOLD}", flush=True)
    print(f"# Workers: {n_workers}", flush=True)

    # Chunk size
    chunk_size = (HI - LO) // (n_workers * 4)
    chunks = []
    pos = LO
    while pos <= HI:
        chunks.append((pos, min(pos + chunk_size - 1, HI)))
        pos += chunk_size
    print(f"# Chunks: {len(chunks)}", flush=True)

    global_max = -1.0
    global_max_n = -1
    all_exceed = []
    total = 0

    with Pool(n_workers) as pool:
        for count, lm, lex in pool.imap_unordered(worker, chunks):
            total += count
            if lex:
                # First entry of lex is (max_n, max_h) of the chunk
                mn, mh = lex[0]
                if mh > global_max:
                    global_max = mh
                    global_max_n = mn
                # rest are exceedances
                for nx, hx in lex[1:]:
                    all_exceed.append((nx, hx))

    print(f"# Total odd n processed: {total}", flush=True)
    print(f"# Global max h: {global_max:.7f} at n = {global_max_n}", flush=True)
    if all_exceed:
        print(f"# Exceedances (n with h > {THRESHOLD}):", flush=True)
        for n, h in sorted(all_exceed, key=lambda x: -x[1])[:20]:
            print(f"   n = {n}, h = {h:.7f}", flush=True)
    else:
        print(f"# No exceedances. Champion 993 (h = 0.2256541) remains the absolute leader on [1, {HI}].", flush=True)


if __name__ == "__main__":
    main()
