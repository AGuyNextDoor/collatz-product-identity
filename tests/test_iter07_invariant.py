"""Itération 07 : recherche numérique d'invariant approximatif."""
from math import log
import numpy as np
from collatz import T


def v2(n: int) -> int:
    k = 0
    while n % 2 == 0 and n > 0:
        n //= 2
        k += 1
    return k


def features(n: int) -> np.ndarray:
    return np.array([n, log(n) if n > 0 else 0.0, float(v2(n)), 1.0])


def main() -> None:
    rng = np.random.default_rng(0)
    N = 5000
    ns = np.arange(2, N + 2)
    X = np.array([features(int(n)) for n in ns])
    Y = np.array([features(int(T(int(n)))) for n in ns])

    # Regression : trouve w tel que Y @ w ≈ μ * (X @ w) avec μ minimisant le résidu et |μ|<1
    # On normalise w, et cherche les couples (μ, w) tels que (Y - μ X) w ≈ 0
    # → SVD de M(μ) = Y - μ X, on cherche μ minimisant la plus petite valeur singulière.
    best = (None, None, float("inf"))
    for mu in np.linspace(-1.5, 1.5, 301):
        M = Y - mu * X
        s = np.linalg.svd(M, compute_uv=False)
        if s[-1] < best[2]:
            best = (mu, None, float(s[-1]))
    mu_star = best[0]
    print(f"Meilleur μ trouvé : {mu_star:.4f}  (résidu σ_min = {best[2]:.4f})")

    M = Y - mu_star * X
    _, _, vh = np.linalg.svd(M)
    w = vh[-1]
    print(f"Vecteur invariant approché w = {w}")
    print(f"Interprétation : P(n) ≈ {w[0]:.3e}·n + {w[1]:.3e}·log n + {w[2]:.3e}·v2(n) + {w[3]:.3e}")

    # Check : fraction des n où P(T(n)) < P(n)
    Pn = X @ w
    PTn = Y @ w
    if (Pn > 0).all():
        frac = float(((PTn / Pn) < 1).mean())
        print(f"Frac. n où P(T(n))/P(n) < 1 : {frac:.4%}  (besoin = 100 % pour invariant)")
    else:
        print("P prend des valeurs non strictement positives, invariant non admissible.")


if __name__ == "__main__":
    main()
