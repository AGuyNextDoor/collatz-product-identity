"""Itération 238 : taux de collapse (1-child) à différentes profondeurs k."""
import sys
sys.path.insert(0, "tests")
from test_iter226_symbolic_descent import symbolic_descent


def collapse_rate(k: int) -> tuple[int, int, int, int]:
    """Retourne (|R_k|, |R_{k+1}|, splits, collapses) où :
    - splits = nb récalcitrants k qui produisent 2 enfants à k+1
    - collapses = nb récalcitrants k qui produisent 1 enfant à k+1
    """
    cert_k = symbolic_descent(k, max_steps=400)
    cert_k1 = symbolic_descent(k + 1, max_steps=400)
    unproven_k = {r for r, v in cert_k.items() if v is None}
    unproven_k1 = {r for r, v in cert_k1.items() if v is None}
    mod_k = 1 << k

    splits = 0
    collapses = 0
    for r in unproven_k:
        l1 = r in unproven_k1
        l2 = (r + mod_k) in unproven_k1
        if l1 and l2:
            splits += 1
        elif l1 or l2:
            collapses += 1

    return len(unproven_k), len(unproven_k1), splits, collapses


def main() -> None:
    print(f"{'k':>3} → {'k+1':>3} : {'|R_k|':>8} {'|R_(k+1)|':>10} {'splits':>8} {'collapses':>10} {'ratio_c':>10}")
    for k in [12, 13, 14, 15, 16, 17, 18, 19]:
        Rk, Rk1, sp, co = collapse_rate(k)
        print(f"{k:>3} → {k+1:>3} : {Rk:>8} {Rk1:>10} {sp:>8} {co:>10} {co/Rk:>10.4%}")


if __name__ == "__main__":
    main()
