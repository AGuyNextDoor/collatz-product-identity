"""Test la réduction : Conjecture 395.1 ⟺ S := Σ_{i odd} 1/collatzSeq(i) ≤ 0.6.

Pour chaque orbite Collatz, on calcule :
  - S(n) = somme des inverses aux pas impairs
  - R(n) = max correction(n,t)/(n·3^ν₃(n,t))
  - Vérifier R ≤ S/(3-S) (relation algébrique de la réduction)
"""
from collatz import T
from fractions import Fraction


def compute_S_and_R(n: int, max_steps: int = 5000):
    cur = n
    nu3 = 0
    three_pow = 1
    two_pow = 1
    S = 0.0
    R_max = 0.0
    while cur != 1 and max_steps > 0:
        max_steps -= 1
        if cur % 2 == 1:
            # pas impair
            S += 1.0 / cur
            cur = 3 * cur + 1
            nu3 += 1
            three_pow *= 3
        else:
            cur //= 2
            two_pow *= 2
        # R(t) = correction / (n · 3^ν₃) = (cur · 2^ν₂ - n·3^ν₃) / (n·3^ν₃)
        c = cur * two_pow - n * three_pow
        if c > 0:
            r = c / (n * three_pow)
            if r > R_max:
                R_max = r
    return S, R_max


def main():
    print(f"{'n':>10} {'S':>10} {'S/(3-S)':>12} {'R observé':>14} {'OK?':>6}")
    for n in [27, 97, 871, 993, 6171, 27114424]:
        S, R = compute_S_and_R(n)
        bound = S / (3 - S) if S < 3 else float("inf")
        ok = abs(R - bound) < 0.01 or R <= bound
        print(f"{n:>10} {S:>10.5f} {bound:>12.5f} {R:>14.5f} {'✓' if ok else '✗':>6}")

    # Max S sur [1, 10000]
    print("\nMax S sur n ∈ [1, 10000] :")
    max_S = 0.0
    arg_max = 0
    for n in range(1, 10001):
        S, R = compute_S_and_R(n)
        if S > max_S:
            max_S = S
            arg_max = n
    print(f"  Max S = {max_S:.6f} atteint en n = {arg_max}")
    print(f"  R correspondant : {compute_S_and_R(arg_max)[1]:.6f}")
    print(f"  Borne 395.1 (R ≤ 0.253142) : ratio S/(3-S) = {max_S/(3-max_S):.6f}")


if __name__ == "__main__":
    main()
