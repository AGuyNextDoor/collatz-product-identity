"""Itération 12 : taille de l'arbre des préimages de 1."""
from collatz import T


def preimages(n: int) -> list[int]:
    """Toutes les préimages directes de n sous T."""
    out = [2 * n]
    if n > 1 and (n - 1) % 3 == 0:
        m = (n - 1) // 3
        if m % 2 == 1 and m > 0:
            # éviter de réintroduire le cycle trivial 1 -> 4 -> 2 -> 1
            if m != 1:
                out.append(m)
    return out


def main() -> None:
    A = {1}
    print(f"{'k':>3} {'|A_k|':>10} {'min(A_k)':>12} {'max(A_k)':>14}  ratio")
    prev = 1
    for k in range(1, 35):
        new = set()
        for n in A:
            new.update(preimages(n))
        new -= A
        if not new:
            break
        ratio = len(new) / prev if prev > 0 else float("nan")
        print(f"{k:>3} {len(new):>10} {min(new):>12} {max(new):>14}  {ratio:.4f}")
        A |= new
        prev = len(new)

    print(f"\nTotal éléments dans l'arbre des préimages (jusqu'à k=30) : {len(A)}")
    print(f"Si Collatz vraie, lim_{{k→∞}} |⋃ A_k| / N = 1 pour toute borne N.")


if __name__ == "__main__":
    main()
