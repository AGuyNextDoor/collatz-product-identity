"""Itération 233 : structure mod 16 des récalcitrants mod 2^28."""
import sys
sys.path.insert(0, "tests")
from test_iter232_parallel import parallel_descent, symbolic_descent_one
from collections import Counter


def main() -> None:
    # On reprend les récalcitrants à k=24 (déjà calculé en cache, ou rapide)
    # Ici on refait à k=20 pour rapidité
    from test_iter226_symbolic_descent import symbolic_descent
    cert = symbolic_descent(20, max_steps=400)
    unproven = [r for r, v in cert.items() if v is None]
    print(f"Récalcitrants à k=20 : {len(unproven)}")

    # Distribution mod 16
    by_mod16 = Counter(r % 16 for r in unproven)
    print(f"\nDistribution mod 16 :")
    for m in sorted(by_mod16):
        print(f"  r ≡ {m:>2} (mod 16) : {by_mod16[m]:>6} ({by_mod16[m]/len(unproven):.2%})")

    # Si l'on combine avec lemme 231.1 (récalcitrants ⊂ {3, 7} mod 8)
    # alors mod 16 doit être dans {3, 7, 11, 15}
    expected = {3, 7, 11, 15}
    actual = set(by_mod16.keys())
    print(f"\nClasses mod 16 attendues (en cohérence avec lemme 231.1) : {expected}")
    print(f"Classes mod 16 observées : {actual}")
    print(f"Cohérent : {expected == actual}")


if __name__ == "__main__":
    main()
