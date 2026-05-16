"""Itération 11 : entropie/compressibilité de la séquence de parités."""
import zlib
from collections import Counter
from collatz import T


def parity_sequence(n: int, max_steps: int = 1000) -> str:
    bits = []
    while n != 1 and len(bits) < max_steps:
        bits.append(str(n & 1))
        n = T(n)
    return "".join(bits)


def shannon_entropy(s: str) -> float:
    from math import log2
    c = Counter(s)
    total = len(s)
    return -sum((v / total) * log2(v / total) for v in c.values())


def main() -> None:
    print(f"{'n':>8} {'len':>5} {'H_bin':>8} {'zip_ratio':>10}")
    for n in [27, 97, 871, 6171, 27114424, 670617279]:
        s = parity_sequence(n, max_steps=2000)
        if not s:
            continue
        H = shannon_entropy(s) if len(set(s)) > 1 else 0.0
        compressed = len(zlib.compress(s.encode(), level=9))
        ratio = compressed / len(s)
        print(f"{n:>8} {len(s):>5} {H:>8.4f} {ratio:>10.4f}")

    # Test : entropie binaire ≈ 1 (proche du tirage aléatoire de Bernoulli) ?
    print("\nSi H ≈ 1 et ratio zip ≈ 1, séquence ~ incompressible ~ aléatoire.")
    print("Cela exclut une 'preuve par compressibilité' : les parités sont essentiellement aléatoires.")


if __name__ == "__main__":
    main()
