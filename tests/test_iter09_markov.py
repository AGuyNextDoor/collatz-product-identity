"""Itération 09 : opérateur de Markov sur résidus mod 2^k · 3^l."""
from math import log2
import numpy as np
from collatz import T2


def build_residue_operator(k: int, ell: int) -> tuple[np.ndarray, int]:
    """Construit la matrice de l'opérateur de T2 sur Z/(2^k · 3^l)Z.

    On utilise T2 (Syracuse comprimé) qui n'a pas de moitié inutile.
    """
    M = (2 ** k) * (3 ** ell)
    P = np.zeros((M, M), dtype=float)
    for r in range(M):
        # T2 sur le résidu r : doit calculer T2(r mod M) mod M
        # Comme T2(n) dépend de la parité de n, qui est r mod 2,
        # et que la suite est déterministe, on a P[T2(r) mod M, r] = 1
        new_r = T2(r if r > 0 else M)
        P[new_r % M, r] = 1.0
    return P, M


def main() -> None:
    for k, ell in [(3, 2), (4, 3), (5, 3), (6, 3)]:
        P, M = build_residue_operator(k, ell)
        eigs = np.linalg.eigvals(P)
        rho = max(abs(eigs))
        print(f"k={k} l={ell} M={M:>6}  rho(P) = {rho:.6f}  "
              f"|eigs|>=0.99 : {int(sum(abs(e) >= 0.99 for e in eigs))}")
    # Discussion : ρ(P) = 1 systématiquement, parce que P est une permutation
    # (chaque résidu a exactement une image), donc P est unitaire (en fait
    # une matrice de permutation). Le rayon spectral est nécessairement 1.
    print("\nObservation : P est une matrice de permutation déterministe (T2 unique).")
    print("→ ρ(P) = 1 toujours. Aucune contraction spectrale possible sur résidus seuls.")
    print("→ Il faudrait pondérer par la *taille* de l'élément, ce qui ramène au")
    print("  drift logarithmique (itération 01).")


if __name__ == "__main__":
    main()
