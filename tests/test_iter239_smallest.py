"""Itération 239 : plus petit n récalcitrant à chaque k."""
import sys
sys.path.insert(0, "tests")
from test_iter226_symbolic_descent import symbolic_descent
from collatz import total_stopping_time, max_value


def main() -> None:
    print(f"{'k':>3} {'plus petit n récalcitrant':>30} {'σ(n)':>6} {'max orbite':>12}")
    for k in [8, 10, 12, 14, 16, 18, 20]:
        cert = symbolic_descent(k, max_steps=400)
        # plus petit n récalcitrant = plus petit r non prouvé (sauf r=0, qui correspondait à n = 2^k qui est pair)
        unproven = sorted(r for r, v in cert.items() if v is None and r > 1)
        if unproven:
            smallest_r = unproven[0]
            ts = total_stopping_time(smallest_r, max_steps=1000)
            mx = max_value(smallest_r, max_steps=1000)
            print(f"{k:>3} {smallest_r:>30} {ts:>6} {mx:>12}")


if __name__ == "__main__":
    main()
