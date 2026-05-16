"""Itération 240 : algorithme étendu — explore au-delà de k étapes en suivant
la dynamique par sous-classes mod 2^k pour chaque résidu non-couvert.

Plus précisément : après k étapes T_2 où on suit a·q + b, si descent non prouvée,
on prend la classe résiduelle de b mod 2^k et on continue récursivement.

Cela revient à descendre de "niveau" : k niveaux T_2 par récursion sur les sous-arbres.
"""
import sys
sys.path.insert(0, "tests")
from fractions import Fraction


def extended_descent(k: int, r: int, max_levels: int = 5) -> tuple[int, str] | None:
    """Tente de prouver descente pour résidu r mod 2^k via récursion.

    Retourne (j, "L0") si descente directe en j étapes,
    ou (j, "L{level}") si descente après level récursions,
    ou None si non prouvable.
    """
    mod = 1 << k
    if extended_descent_direct(k, r) is not None:
        return (extended_descent_direct(k, r), "L0")

    # Niveau supérieur : tracer où r se trouve après k étapes.
    # T_2^k(n) avec n = q·mod + r. On suit (a, b) après exactement k étapes.
    a = Fraction(mod)
    b = Fraction(r)
    for j in range(1, k + 1):
        if a.denominator != 1 or b.denominator != 1:
            return None
        a_int, b_int = int(a), int(b)
        if a_int % 2 == 0:
            parity = b_int % 2
        else:
            return None
        if parity == 0:
            a = a / 2
            b = b / 2
        else:
            a = 3 * a / 2
            b = (3 * b + 1) / 2
    # Après k étapes, T_2^k(n) = a*q + b où a = 3^J, b = ?
    # Cette valeur est dans la classe résiduelle b mod mod (mais q varie).
    # Si a < mod : T_2^k(n) < mod·q + r ssi a·q + b < mod·q + r, déjà testé.
    # Si a ≥ mod : T_2^k(n) ≥ n pour q grand. Pas de descente.
    return None


def extended_descent_direct(k: int, r: int, max_steps: int | None = None) -> int | None:
    """Comme symbolic_descent_one mais on s'arrête à max_steps = k par défaut."""
    if max_steps is None:
        max_steps = k
    mod = 1 << k
    a = Fraction(mod)
    b = Fraction(r)
    for j in range(1, max_steps + 1):
        if a.denominator != 1 or b.denominator != 1:
            return None
        a_int, b_int = int(a), int(b)
        if a_int % 2 == 0:
            parity = b_int % 2
        else:
            return None
        if parity == 0:
            a = a / 2
            b = b / 2
        else:
            a = 3 * a / 2
            b = (3 * b + 1) / 2
        q_min = 1 if r == 0 else 0
        if a < mod:
            lhs = a * q_min + b
            rhs = mod * q_min + r if r > 0 else mod
            if lhs < rhs:
                return j
    return None


def main() -> None:
    # Tente prouver r=27 mod 2^k pour k=8..28
    print("Tentative de prouver r=27 à différentes k via extended descent :")
    for k in [8, 16, 24, 32, 40, 60]:
        if k <= 30:
            res = extended_descent_direct(k, 27, max_steps=k)
            print(f"  k={k}: direct {res}")
        else:
            print(f"  k={k}: trop grand pour brute force")

    # En réalité, pour prouver r=27 il faut k ≥ argmin_j {T_2^j(27) < 27}
    # Voyons à quel j T_2^j(27) descend pour la 1ère fois sous 27
    from collatz import T2
    n = 27
    for j in range(1, 200):
        n = T2(n)
        if n < 27:
            print(f"\nT_2^{j}(27) = {n} < 27, premier descente.")
            break


if __name__ == "__main__":
    main()
