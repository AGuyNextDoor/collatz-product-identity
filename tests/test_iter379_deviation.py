"""Itération 379 : taux de décroissance empirique de l'ensemble exceptionnel.

Pour chaque N de la forme 2^k, on compte la fraction d'entiers dans [N, 2N]
dont l'orbite a un "drift moyen" trop éloigné de l'attendu log_2(3/4)/2 ≈ -0.105.

Si la fraction décroît super-polynomialement (en exp(-c·log²N) ou plus rapide),
alors l'idée originale 6 (iter 378) tient potentiellement.
"""
from math import log, log2, exp
from collatz import T2


def orbit_drift(n: int, max_steps: int = 5000) -> tuple[float, int]:
    """Renvoie (drift moyen par pas, nombre de pas).
    Drift = (log2 final - log2 initial) / k.
    """
    if n <= 1:
        return 0.0, 0
    start_log = log2(n)
    k = 0
    cur = n
    while cur != 1 and k < max_steps:
        cur = T2(cur)
        k += 1
    if cur != 1:
        return float("nan"), k
    final_log = log2(cur)
    return (final_log - start_log) / k, k


def main() -> None:
    expected_drift = log2(3/4) / 2  # ≈ -0.2075 pour T_2

    print(f"Drift attendu (par pas T_2) : {expected_drift:.4f}")
    print(f"\n{'k':>3} {'N':>8} {'#exceptionnels (|drift-exp|>0.05)':>40} {'fraction':>10}")
    for k in [8, 10, 12, 14, 16]:
        N = 1 << k
        exc = 0
        total = 0
        for n in range(N, 2*N, 2):  # impairs seulement, plus représentatifs
            total += 1
            d, _ = orbit_drift(n)
            if abs(d - expected_drift) > 0.05:
                exc += 1
        frac = exc / total if total else 0
        print(f"{k:>3} {N:>8} {exc:>40} {frac:>10.4%}")

    # Estimation du taux
    print("\nSi fraction = C·exp(-c·log²N), alors -log(fraction) ≈ c·log²N.")
    print("Numériquement, log(fraction) vs log²N donne le taux empirique.")


if __name__ == "__main__":
    main()
