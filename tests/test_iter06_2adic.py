"""Itération 06 : vérifie numériquement la conjugaison Q ∘ T2 = σ ∘ Q."""
from collatz import T2


def Q(n: int, depth: int = 32) -> list[int]:
    """Parity vector de longueur `depth` pour n entier."""
    out = []
    x = n
    for _ in range(depth):
        out.append(x & 1)
        x = T2(x) if x != 0 else 0
    return out


def shift(seq: list[int]) -> list[int]:
    return seq[1:] + [0]


def main() -> None:
    depth = 24
    print(f"Vérif Q ∘ T2 = σ ∘ Q pour n=1..20, profondeur {depth}")
    bad = 0
    for n in range(1, 21):
        if n == 0:
            continue
        a = Q(T2(n) if T2(n) > 0 else 1, depth - 1)
        b = shift(Q(n, depth))[: depth - 1]
        if a != b:
            print(f"  n={n} MISMATCH a={a[:8]} b={b[:8]}")
            bad += 1
    print(f"\nMismatches : {bad}/20  (devrait être 0 pour n!=0)")

    # Quelques Q(n) — montre qu'il n'y a pas de pattern simple
    print("\nQ(n) pour n = 1..16 (24 bits) :")
    for n in range(1, 17):
        q = Q(n, depth)
        print(f"  Q({n:>3}) = {''.join(str(b) for b in q)}")


if __name__ == "__main__":
    main()
