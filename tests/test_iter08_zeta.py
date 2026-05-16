"""Itération 08 : taille empirique de σ(n) et convergence de la série G(s)."""
from math import log
from collatz import total_stopping_time


def main() -> None:
    N = 200_000
    sigmas: list[int] = []
    for n in range(2, N + 1):
        ts = total_stopping_time(n, max_steps=100_000)
        sigmas.append(ts if ts is not None else -1)

    if any(s == -1 for s in sigmas):
        print("Au moins un n n'a pas atteint 1 dans la borne — suspect.")
        return

    # Croissance de σ(n) : log σ(n) vs log log n et log n
    import statistics as st
    log_n = [log(n) for n in range(2, N + 1)]
    log_sig = [log(s) for s in sigmas]
    # régression simple log σ ≈ α + β log n
    n_pts = len(log_n)
    mean_x = sum(log_n) / n_pts
    mean_y = sum(log_sig) / n_pts
    cov = sum((log_n[i] - mean_x) * (log_sig[i] - mean_y) for i in range(n_pts)) / n_pts
    var_x = sum((x - mean_x) ** 2 for x in log_n) / n_pts
    beta = cov / var_x
    alpha = mean_y - beta * mean_x
    print(f"Régression log σ(n) = α + β log n")
    print(f"  α = {alpha:.4f}  β = {beta:.4f}  (Collatz suggère β=1 si σ ~ log n^c avec c=1)")
    print(f"  → σ(n) ≈ {pow(2.71828, alpha):.3f} · n^{beta:.3f}")
    print(f"  Mais c'est une *moyenne* — il existe des n (ex. n=27) où σ est anormalement grand.")
    print(f"  max σ pour n ≤ {N} : {max(sigmas)} atteint en n ≈ {sigmas.index(max(sigmas)) + 2}")


if __name__ == "__main__":
    main()
