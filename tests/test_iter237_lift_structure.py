"""Itération 237 : structure de lift des récalcitrants.

Hypothèse : si r est récalcitrant mod 2^k, alors r ou r + 2^k est récalcitrant mod 2^(k+1).
"""
import sys
sys.path.insert(0, "tests")
from test_iter226_symbolic_descent import symbolic_descent


def main() -> None:
    cert_k = symbolic_descent(18, max_steps=400)
    cert_k1 = symbolic_descent(19, max_steps=400)

    unproven_k = {r for r, v in cert_k.items() if v is None}
    unproven_k1 = {r for r, v in cert_k1.items() if v is None}

    mod_k = 1 << 18

    # Pour chaque r dans unproven_k, vérifier que {r, r + 2^k} a au moins un récalcitrant
    lifts_present = 0
    both_present = 0
    none_present = 0
    for r in unproven_k:
        l1 = r in unproven_k1
        l2 = (r + mod_k) in unproven_k1
        if l1 and l2:
            both_present += 1
        elif l1 or l2:
            lifts_present += 1
        else:
            none_present += 1

    print(f"k={18}, |unproven_k| = {len(unproven_k)}")
    print(f"k={19}, |unproven_k1| = {len(unproven_k1)}")
    print(f"\nPour chaque récalcitrant r mod 2^k :")
    print(f"  Les deux lifts (r, r+2^k) récalcitrants : {both_present}")
    print(f"  Un seul lift récalcitrant : {lifts_present}")
    print(f"  Aucun lift récalcitrant : {none_present}")

    # Lemme : si Lemme structurel correct, none_present = 0.
    if none_present == 0:
        print(f"\n✓ LEMME 237.1 VÉRIFIÉ EMPIRIQUEMENT à k=18→19")
        print(f"  Tout récalcitrant mod 2^k a au moins un lift récalcitrant mod 2^(k+1).")
    else:
        print(f"\n✗ Contradiction : {none_present} récalcitrants disparaissent au lift.")

    # Quels récalcitrants "splittent" (les deux lifts présents) vs "stables" ?
    print(f"\nTaux de split : {both_present/len(unproven_k):.2%}")
    print(f"Taux de stable (un seul lift) : {lifts_present/len(unproven_k):.2%}")


if __name__ == "__main__":
    main()
