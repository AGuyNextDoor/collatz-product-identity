"""Itération 227 : extension de la descente certifiée à k=20."""
import sys
sys.path.insert(0, "tests")
from test_iter226_symbolic_descent import symbolic_descent
from math import log2


def main() -> None:
    print(f"{'k':>3} {'mod':>10} {'prouvé':>10} {'fraction':>12} {'1-frac':>14}")
    fractions = []
    for k in [4, 6, 8, 10, 12, 14, 16, 18]:
        cert = symbolic_descent(k, max_steps=300)
        proven = sum(1 for v in cert.values() if v is not None)
        total = len(cert)
        frac = proven / total
        fractions.append((k, frac))
        print(f"{k:>3} {total:>10} {proven:>10} {frac:>12.6%} {1-frac:>14.6%}")

    # Test : 1 − frac(k) décroît comme C / 2^(α k) ?
    print("\nDécroissance de (1 − frac) :")
    for i in range(1, len(fractions)):
        k1, f1 = fractions[i - 1]
        k2, f2 = fractions[i]
        u1, u2 = 1 - f1, 1 - f2
        if u1 > 0 and u2 > 0:
            ratio = u2 / u1
            alpha = -log2(ratio) / (k2 - k1)
            print(f"  k {k1}→{k2}: (1-frac) {u1:.4%} → {u2:.4%}, ratio={ratio:.4f}, α={alpha:.4f}")


if __name__ == "__main__":
    main()
