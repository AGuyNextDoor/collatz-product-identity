"""Itération 04 : recherche d'une fonction de Lyapunov.

Cherche, parmi une famille paramétrique simple, le pourcentage de n où
Φ(T(n)) < Φ(n). Si jamais 100 %, on a une candidate.
"""
from math import log
from collatz import T


def v2(n: int) -> int:
    if n == 0:
        return 0
    k = 0
    while n % 2 == 0:
        n //= 2
        k += 1
    return k


def make_phi(form: str, gamma: float, offset: int):
    if form == "log_minus_v2":
        return lambda n: log(n) - gamma * v2(n + offset) if n > 0 else 0.0
    if form == "log_plus_log_odd":
        # log(odd part) + alpha * log(n)
        def f(n: int) -> float:
            m = n
            while m % 2 == 0:
                m //= 2
            return log(max(m, 1)) + gamma * log(n)
        return f
    raise ValueError(form)


def eval_phi_decreasing(phi, N: int) -> tuple[int, int]:
    ok = 0
    total = 0
    for n in range(2, N + 1):
        total += 1
        if phi(T(n)) < phi(n):
            ok += 1
    return ok, total


def main() -> None:
    N = 10_000
    print(f"Tests sur n=2..{N}")
    for form, gamma, offset in [
        ("log_minus_v2", 1.0, 0),
        ("log_minus_v2", 2.0, 0),
        ("log_minus_v2", 5.0, 0),
        ("log_minus_v2", 1.0, 1),
        ("log_minus_v2", 2.0, 1),
        ("log_plus_log_odd", 0.0, 0),
        ("log_plus_log_odd", 0.5, 0),
        ("log_plus_log_odd", -0.5, 0),
    ]:
        phi = make_phi(form, gamma, offset)
        ok, total = eval_phi_decreasing(phi, N)
        print(f"  {form:>22} gamma={gamma:>5} off={offset}  OK = {ok}/{total} = {ok/total:.4%}")


if __name__ == "__main__":
    main()
