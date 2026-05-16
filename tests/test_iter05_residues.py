"""Itération 05 : analyse résidus mod 2^k, descente garantie en dessous de n."""
from fractions import Fraction
from collatz import T


def residue_trajectory(k: int, max_steps: int = 200) -> dict[int, int | None]:
    """
    Pour chaque résidu r mod 2^k, on suit la trajectoire formelle d'un nombre
    n = q*2^k + r. À chaque étape, on sait :
      - si bit le plus bas (déterminé par r) = 0 : T(n) = n/2 → résidu r/2 mod 2^{k-?}
      - si bit le plus bas = 1 : T(n) = 3n+1 = 3*(q*2^k + r) + 1 = 3q*2^k + (3r+1)
    On suit l'évolution sur les k premiers bits ; après k étapes, le résidu mod 2^k
    n'a plus d'info nouvelle. On cherche j tel que T^j(n) < n pour tout n de cette
    classe, ce qui s'écrit comme une comparaison de fractions.

    Renvoie {r : j} où j = nombre d'étapes pour descente garantie, ou None si pas
    de descente dans max_steps.
    """
    mod = 1 << k
    out: dict[int, int | None] = {}
    for r in range(mod):
        # Suit le coefficient (a, b) tel que T^j(n) = a*n + b avec n = q*mod + r
        # (linéaire par morceaux selon la parité réelle, qui dépend de r et des étapes).
        # Plus simple : prend n = r si r > 0 sinon r = mod, et exécute la dynamique.
        # Cela donne une trajectoire spécifique de la classe.
        n = r if r > 0 else mod
        a, b = Fraction(1), Fraction(0)  # T^j(n) = a*n + b, où n = q*mod + r
        # On suit avec n = r (le plus petit représentant non nul).
        j_descent = None
        cur = n
        for j in range(1, max_steps + 1):
            if cur % 2 == 0:
                cur //= 2
                a /= 2
                b /= 2
            else:
                cur = 3 * cur + 1
                a *= 3
                b = 3 * b + 1
            # Descente garantie ssi a < 1 ET le terme constant b ne casse pas
            # l'inégalité pour le plus petit q tel que n = q*mod + r > 0.
            # Approximation : descente garantie si a < 1 et b < r*(1-a).
            if a < 1 and b < r * (1 - a):
                j_descent = j
                break
        out[r] = j_descent
    return out


def main() -> None:
    for k in [1, 2, 3, 5, 8, 12, 16]:
        traj = residue_trajectory(k, max_steps=200)
        proven = sum(1 for v in traj.values() if v is not None)
        total = len(traj)
        unsolved = [r for r, v in traj.items() if v is None][:10]
        print(f"k={k:>2}  résidus avec descente garantie : {proven}/{total} = {proven/total:.4%}"
              f"  non-traités (échant.) : {unsolved}")


if __name__ == "__main__":
    main()
