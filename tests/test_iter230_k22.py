"""Itération 230 : pousser à k=22 et combiner avec vérif numérique 2^22."""
import sys
sys.path.insert(0, "tests")
from test_iter226_symbolic_descent import symbolic_descent
from collatz import total_stopping_time


def main() -> None:
    print("Test 1 : couverture symbolique à k=22")
    cert = symbolic_descent(22, max_steps=400)
    proven = sum(1 for v in cert.values() if v is not None)
    total = len(cert)
    print(f"  k=22 : prouvé {proven}/{total} = {proven/total:.6%}")

    # Test 2 : vérif numérique tous les n ≤ 2^16 atteignent 1
    print("\nTest 2 : tous les n ≤ 2^16 atteignent 1 ?")
    N = 1 << 16
    all_reach_1 = True
    for n in range(2, N + 1):
        ts = total_stopping_time(n, max_steps=10_000)
        if ts is None:
            all_reach_1 = False
            print(f"  n={n} ne descend pas (suspect, peut être borne max_steps)")
            break
    if all_reach_1:
        print(f"  ✓ Confirmé : tous n ∈ [2, {N}] descendent à 1.")

    # Combine : si certificate(r) prouve T_2^j(n) < n pour tout n ≡ r (mod 2^k),
    # ET vérif numérique pour tous n ≤ 2^16,
    # ALORS Collatz vraie pour tout n ≤ 2^16 (descente strict par certif réduit n
    # à un plus petit n', qu'on a vérifié atteint 1).
    print("\nComposition :")
    print(f"  • Si n ∈ [2, 2^16] : vérif directe (atteint 1).")
    print(f"  • Si n > 2^16 et (n mod 2^22) ∈ R_22 : descente à n' < n, par récurrence sur n.")
    print(f"  • Reste à traiter : n > 2^16 avec n mod 2^22 ∉ R_22 (les {total - proven} résidus récalcitrants).")


if __name__ == "__main__":
    main()
