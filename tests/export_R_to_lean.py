"""Export certificat R_k pour Lean (option C).

Pour k=14 : exporte la liste R_14 (résidus certifiés) comme table Lean,
permettant une preuve symbolique en Lean au lieu d'énumération native.

Pour k=20 ou 30, la table est énorme (millions de résidus), donc on encode
plutôt les exceptions (récalcitrants).
"""
import sys
sys.path.insert(0, '/Users/martinvielvoye/syracure_proof/tests')
from test_iter226_symbolic_descent import symbolic_descent


def main():
    # Pour k=14 : 17 récalcitrants seulement, table petite
    k = 14
    cert = symbolic_descent(k, max_steps=200)
    unproven = sorted(r for r, v in cert.items() if v is None)
    proven_with_j = {r: v for r, v in cert.items() if v is not None}

    print(f"-- Auto-generated Lean table from symbolic_descent(k={k})")
    print(f"-- {len(proven_with_j)} résidus certifiés, {len(unproven)} récalcitrants")
    print()
    print(f"-- Liste des résidus RÉCALCITRANTS mod 2^{k}:")
    print(f"def recalcitrant_residues_k{k} : List ℕ := [")
    for r in unproven:
        print(f"  {r},")
    print("]")
    print()
    print(f"-- Lemma: ce sont précisément les {len(unproven)} récalcitrants")
    print(f"-- Tous les autres résidus (parmi 2^{k} = {1 << k}) ont descente certifiée.")


if __name__ == "__main__":
    main()
