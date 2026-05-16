"""Itération 231 : pousser à k=24, structure des récalcitrants."""
import sys
sys.path.insert(0, "tests")
from test_iter226_symbolic_descent import symbolic_descent


def main() -> None:
    cert = symbolic_descent(24, max_steps=500)
    proven = sum(1 for v in cert.values() if v is not None)
    total = len(cert)
    print(f"k=24 : prouvé {proven}/{total} = {proven/total:.6%}")

    unproven = sorted(r for r, v in cert.items() if v is None)
    print(f"\n# récalcitrants : {len(unproven)}")
    print(f"Premiers : {unproven[:15]}")

    # Analyse : combien des récalcitrants ont r ≡ 7 mod 8 ?
    # On sait que n ≡ 7 mod 8 a un "stem" particulier (3n+1 ≡ 6 mod 8, qui /2 → 3 mod 4, encore impair)
    by_mod8 = {}
    for r in unproven:
        m = r % 8
        by_mod8[m] = by_mod8.get(m, 0) + 1
    print(f"\nDistribution des récalcitrants mod 8 :")
    for m in sorted(by_mod8):
        print(f"  r ≡ {m} (mod 8) : {by_mod8[m]} ({by_mod8[m]/len(unproven):.2%})")


if __name__ == "__main__":
    main()
