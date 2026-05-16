"""Itération 10 : pression topologique de l'opérateur de transfert."""
from math import log, exp
import numpy as np
from collatz import T2


def topological_pressure(alpha: float, N: int = 50_000, n_steps: int = 50) -> float:
    """Approximation de P(α) = lim (1/n) log Σ_m w_α(orbite_n(m))
    sur m ∈ [1, N].
    """
    log_sum = -float("inf")
    for m in range(1, N + 1):
        x = m
        log_w = 0.0
        for _ in range(n_steps):
            if x % 2 == 0:
                log_w -= alpha * log(2)
            else:
                log_w -= alpha * log(1.5)
            x = T2(x)
            if x == 1:
                break
        # log-sum-exp
        if log_sum == -float("inf"):
            log_sum = log_w
        else:
            big = max(log_sum, log_w)
            log_sum = big + log(exp(log_sum - big) + exp(log_w - big))
    return log_sum / n_steps


def main() -> None:
    print(f"{'α':>6} {'P(α) ~ rayon spectral log':>30}")
    for alpha in [0.0, 0.2, 0.4, 0.585, 0.6, 0.8, 1.0, 1.2, 1.5]:
        P = topological_pressure(alpha)
        print(f"{alpha:>6.3f} {P:>30.6f}")
    print("\nValeur attendue : P(α) = 0 pour α = log 3 / log 2 - 1 ≈ 0.585 (analogue Hausdorff).")
    print("Mais cela donne le spectre *moyen* — pas une contraction sur chaque orbite.")


if __name__ == "__main__":
    main()
