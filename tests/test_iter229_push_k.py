"""Itération 229 : pousse k=20, 22 et analyse la couverture."""
import sys
sys.path.insert(0, "tests")
from test_iter226_symbolic_descent import symbolic_descent


def main() -> None:
    print(f"{'k':>3} {'mod':>10} {'prouvé':>10} {'fraction':>14} {'temps relatif':>16}")
    import time
    for k in [18, 20]:
        start = time.time()
        cert = symbolic_descent(k, max_steps=300)
        elapsed = time.time() - start
        proven = sum(1 for v in cert.values() if v is not None)
        total = len(cert)
        frac = proven / total
        print(f"{k:>3} {total:>10} {proven:>10} {frac:>14.6%} {elapsed:>14.1f}s")

    # Liste des "résidus universellement récalcitrants" : ceux qui restent non-prouvés à tous les k
    # (proxy : leurs résidus non couverts à k=18)
    cert18 = symbolic_descent(18, max_steps=300)
    unproven18 = sorted(r for r, v in cert18.items() if v is None)
    print(f"\nRésidus non prouvés à k=18 : {len(unproven18)}")
    print(f"  Premiers : {unproven18[:20]}")
    print(f"  Derniers : {unproven18[-5:]}")
    # Combien sont impairs ? Ils correspondent aux orbites longues
    odd_unproven = [r for r in unproven18 if r % 2 == 1]
    print(f"  Impairs : {len(odd_unproven)} ({len(odd_unproven)/len(unproven18):.2%})")


if __name__ == "__main__":
    main()
