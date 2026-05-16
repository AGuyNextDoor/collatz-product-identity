"""Itération 394 : Conjecture renforcée et test sur intervalles plus grands."""


def trace_and_max_ratio(n: int, max_steps: int = 50000) -> float:
    cur = n
    max_ratio = 0.0
    three_pow = 1
    two_pow = 1
    for _ in range(max_steps):
        c = cur * two_pow - n * three_pow
        if c > 0:
            r = c / three_pow / n
            if r > max_ratio:
                max_ratio = r
        if cur == 1:
            return max_ratio
        if cur % 2 == 0:
            cur //= 2
            two_pow *= 2
        else:
            cur = 3 * cur + 1
            three_pow *= 3
    return max_ratio


def main() -> None:
    # Push to 1M
    print("Test : max ratio/n sur intervalles croissants")
    print(f"{'borne':>10} {'max ratio/n':>15} {'record n':>12}")
    for upper in [1000, 10000, 100000, 1000000]:
        max_overall = 0.0
        record_n = 0
        for n in range(1, upper + 1):
            r = trace_and_max_ratio(n)
            if r > max_overall:
                max_overall = r
                record_n = n
        print(f"{upper:>10} {max_overall:>15.4f} {record_n:>12}")


if __name__ == "__main__":
    main()
