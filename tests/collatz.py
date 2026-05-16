"""Outil computationnel partagé pour tester des hypothèses sur Syracuse."""
from __future__ import annotations
from math import log2


def T(n: int) -> int:
    """Une étape de Syracuse."""
    return n // 2 if n % 2 == 0 else 3 * n + 1


def T2(n: int) -> int:
    """Syracuse comprimé : sur un impair, retourne (3n+1)/2 directement."""
    if n % 2 == 0:
        return n // 2
    return (3 * n + 1) // 2


def orbit(n: int, max_steps: int = 10_000) -> list[int]:
    """Renvoie l'orbite jusqu'à 1 ou jusqu'à max_steps."""
    seq = [n]
    while n != 1 and len(seq) < max_steps:
        n = T(n)
        seq.append(n)
    return seq


def stopping_time(n: int, max_steps: int = 10_000) -> int | None:
    """Plus petit k tel que T^k(n) < n. None si pas trouvé."""
    if n == 1:
        return 0
    start = n
    for k in range(1, max_steps + 1):
        n = T(n)
        if n < start:
            return k
    return None


def total_stopping_time(n: int, max_steps: int = 10_000) -> int | None:
    """Plus petit k tel que T^k(n) = 1. None si pas trouvé."""
    for k in range(max_steps + 1):
        if n == 1:
            return k
        n = T(n)
    return None


def max_value(n: int, max_steps: int = 100_000) -> int:
    """Valeur maximale atteinte dans l'orbite."""
    m = n
    while n != 1:
        n = T(n)
        if n > m:
            m = n
        if max_steps <= 0:
            break
        max_steps -= 1
    return m


if __name__ == "__main__":
    for n in [1, 2, 3, 27, 97, 871, 6171, 27114424]:
        ts = total_stopping_time(n)
        mx = max_value(n)
        ratio = log2(mx) / log2(n) if n > 1 else float("nan")
        print(f"n={n:>10} total_stop={ts:>6} max={mx:>12} log2(max)/log2(n)={ratio:.3f}")
