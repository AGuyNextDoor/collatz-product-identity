"""Search for any n with Σ_n > 0.69 on [1, 10^7] in parallel."""

from multiprocessing import Pool, cpu_count


def search_chunk(args):
    start, end, threshold = args
    exceedances = []
    max_S = (-1, 0.0)
    for n in range(start, end):
        cur = n
        S = 0.0
        while cur != 1:
            if cur % 2 == 1:
                S += 1.0 / cur
                cur = 3 * cur + 1
            else:
                cur //= 2
        if S > max_S[1]:
            max_S = (n, S)
        if S > threshold:
            exceedances.append((n, S))
    return max_S, exceedances


def main():
    N = 10_000_000
    threshold = 0.689864  # slightly above n=993 max
    chunk_size = 100_000
    chunks = [(i, min(i + chunk_size, N + 1), threshold) for i in range(1, N + 1, chunk_size)]
    print(f"Scanning [1, {N}] for Σ > {threshold} ...")
    with Pool(cpu_count()) as pool:
        results = pool.map(search_chunk, chunks)

    all_exc = []
    global_max = -1, 0.0
    for max_S, excs in results:
        if max_S[1] > global_max[1]:
            global_max = max_S
        all_exc.extend(excs)

    print(f"Max Σ on [1, {N}]: n={global_max[0]}, Σ={global_max[1]:.10f}")
    print(f"Exceedances of {threshold}: {len(all_exc)}")
    if all_exc:
        print("First 10 exceedances:")
        for n, S in sorted(all_exc, key=lambda x: -x[1])[:10]:
            print(f"  n={n}, Σ={S:.10f}")


if __name__ == "__main__":
    main()
