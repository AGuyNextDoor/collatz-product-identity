"""Itération 03 : distribution des minima d'orbite, façon Tao."""
from math import log2
from collatz import T


def min_orbit(n: int) -> int:
    m = n
    while n != 1:
        n = T(n)
        if n < m:
            m = n
    return m  # vaut 1 si la conjecture est vraie pour n


def first_descent_below(n: int, threshold: int) -> int | None:
    """Plus petit k tel que T^k(n) < threshold."""
    start = n
    for k in range(200_000):
        if n < threshold:
            return k
        n = T(n)
    return None


def main() -> None:
    # Confirmation triviale : m(n) = 1 pour tous les n testés (conjecture vérifiée jusqu'à 2^68).
    N = 100_000
    descended = 0
    for n in range(2, N + 1):
        if min_orbit(n) == 1:
            descended += 1
    print(f"Pour n=2..{N}, fraction atteignant 1 : {descended/(N-1):.6f}")

    # Mesure plus fine : à quel "rang log" descend-on ?
    # Pour chaque n, première fois qu'on passe sous f(n) = log(n).
    print("\nVitesse de descente sous log2(n) :")
    sample = [n for n in range(10**4, 10**4 + 50)]
    for n in sample[:10]:
        k_log = first_descent_below(n, max(2, int(log2(n))))
        k_one = next(
            (i for i, v in enumerate(_orbit_iter(n)) if v == 1), None
        )
        print(f"n={n:>6}  k(<log2 n)={k_log!s:>5}  k(=1)={k_one!s:>6}")


def _orbit_iter(n: int):
    yield n
    while n != 1:
        n = T(n)
        yield n


if __name__ == "__main__":
    main()
