"""Itération 226 : preuve symbolique de descente par classe résiduelle mod 2^k.

Pour chaque résidu r mod 2^k, on simule T₂ symboliquement sur n = q·2^k + r,
en suivant les coefficients (a, b) tels que T₂^j(n) = a·q + b avec a, b rationnels.

Descente est prouvée pour la classe r ssi il existe j tel que:
  - a < 1 (le coefficient de q a diminué)
  - ET pour q = 0, T₂^j(r) < r (descente sur les petits représentants)

Renvoie un certificat de descente couvrant une fraction de ℕ.
"""
from fractions import Fraction


def symbolic_descent(k: int, max_steps: int = 200) -> dict[int, tuple[int, Fraction, Fraction] | None]:
    """Pour chaque r mod 2^k, calcule (j, a, b) tel que T₂^j(n) < n pour tout
    n ≡ r (mod 2^k) avec n suffisamment grand, ou None si non prouvable en max_steps.
    """
    mod = 1 << k
    out: dict[int, tuple[int, Fraction, Fraction] | None] = {}

    for r in range(mod):
        # n = q * mod + r, q ∈ ℕ. Si r = 0, le plus petit n non nul est mod.
        # On suit (a, b) tel que T₂^j(n) = a·q + b. Initialement: a=mod, b=r.
        a = Fraction(mod)
        b = Fraction(r)
        proven = None

        for j in range(1, max_steps + 1):
            # Parité de T₂^{j-1}(n) = a·q + b : déterminée si elle ne dépend pas de q.
            # a·q + b est impair ssi (a·q + b) mod 2 = 1.
            # a entier, b entier (rationels mais ici toujours entiers à ce stade).
            # On a a = mod / 2^? et b ∈ ℚ. À tracer plus prudemment.

            # Plus prudemment : on traque les bits bas. À l'itération j, on connaît
            # la parité du résultat ssi a est divisible par 2 (car alors a·q est pair
            # et la parité dépend seulement de b).
            if a.denominator != 1 or b.denominator != 1:
                # On a perdu l'intégralité (cela arrive si on a divisé sans diviser proprement)
                break

            a_int = int(a)
            b_int = int(b)

            if a_int % 2 == 0:
                # Parité = b mod 2, déterminée
                parity = b_int % 2
            else:
                # Parité dépend de q : on ne peut pas conclure symboliquement
                break

            if parity == 0:
                # T₂(n) = n/2 = (a·q + b)/2 → a/2, b/2
                a = a / 2
                b = b / 2
            else:
                # T₂(n) = (3n + 1)/2
                a = 3 * a / 2
                b = (3 * b + 1) / 2

            # Vérifier descente
            # On veut T₂^j(n) < n = mod·q + r pour tout q ≥ q_min
            # T₂^j(n) = a·q + b
            # Donc a·q + b < mod·q + r ⇔ q·(a − mod) < r − b
            # Si a < mod : pour q assez grand, vrai. Plus précisément, on veut pour
            # tout q ≥ q_min(r). Ici on prend q_min = 0 si r > 0 (plus petit représentant est r),
            # ou q_min = 1 si r = 0 (plus petit est mod).
            q_min = 1 if r == 0 else 0

            if a < mod:
                # pente diminuée. Vérifier la condition pour le plus petit q :
                # a·q_min + b < mod·q_min + r
                lhs = a * q_min + b
                rhs = mod * q_min + r if r > 0 else mod  # n = mod quand r=0
                if lhs < rhs:
                    proven = (j, a, b)
                    break

        out[r] = proven

    return out


def main() -> None:
    print(f"{'k':>3} {'mod':>6} {'proven':>8} {'fraction':>10} {'unproven':>30}")
    for k in [1, 2, 3, 4, 5, 6, 7, 8, 10, 12, 14]:
        cert = symbolic_descent(k)
        proven = sum(1 for v in cert.values() if v is not None)
        total = len(cert)
        unproven = [r for r, v in cert.items() if v is None]
        unproven_str = ", ".join(map(str, unproven[:8])) + ("..." if len(unproven) > 8 else "")
        print(f"{k:>3} {total:>6} {proven:>8} {proven/total:>10.4%} {unproven_str:>30}")

    # Exemple détaillé : k=4, voir les certificats
    print("\nCertificat pour k=4 (exemples) :")
    cert = symbolic_descent(4)
    for r in range(16):
        v = cert.get(r)
        if v is not None:
            j, a, b = v
            print(f"  r={r:>3}: T₂^{j}(n) = {a}·q + {b}  (< 16·q + {r} pour tout q ≥ {1 if r == 0 else 0})")
        else:
            print(f"  r={r:>3}: non prouvé")


if __name__ == "__main__":
    main()
