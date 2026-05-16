"""Itération 393 : test extensif de Conjecture 392.1 sur de nombreux n."""
from collatz import T


def trace_and_max_ratio(n: int, max_steps: int = 50000) -> tuple[float, int]:
    """Renvoie (max correction ratio / n, longueur orbite)."""
    cur = n
    nu2 = nu3 = 0
    max_ratio = 0.0
    three_pow = 1
    two_pow = 1
    for step in range(max_steps):
        # correction = cur · 2^ν₂ − n · 3^ν₃
        # ratio = correction / 3^ν₃
        # We want max ratio / n
        c = cur * two_pow - n * three_pow
        if c > 0:
            r = c / three_pow / n
            if r > max_ratio:
                max_ratio = r
        if cur == 1:
            return max_ratio, step
        if cur % 2 == 0:
            cur //= 2
            nu2 += 1
            two_pow *= 2
        else:
            cur = 3 * cur + 1
            nu3 += 1
            three_pow *= 3
    return max_ratio, -1  # didn't terminate


def main() -> None:
    # Test 1: tous les n de 1 à 10000
    print("Test 1 : tous n ∈ [1, 10000]")
    max_overall = 0.0
    record_n = 0
    for n in range(1, 10001):
        r, _ = trace_and_max_ratio(n)
        if r > max_overall:
            max_overall = r
            record_n = n
    print(f"  Max ratio/n sur [1, 10000] : {max_overall:.4f} atteint en n={record_n}")

    # Test 2: les "champions" connus
    print("\nTest 2 : champions de stopping time")
    for n in [27, 703, 871, 6171, 52527, 837799, 8400511, 63728127, 670617279]:
        r, ts = trace_and_max_ratio(n)
        print(f"  n={n:>10}: ratio/n max = {r:.4f}, σ = {ts}")

    # Test 3: n = 2^k - 1 (Mersenne, pire cas log)
    print("\nTest 3 : n = 2^k - 1 (Mersenne)")
    for k in [10, 15, 20, 25]:
        n = (1 << k) - 1
        r, ts = trace_and_max_ratio(n)
        print(f"  n=2^{k}-1={n:>12}: ratio/n max = {r:.4f}, σ = {ts}")


if __name__ == "__main__":
    main()
