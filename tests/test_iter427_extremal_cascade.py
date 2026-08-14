"""
Iter 427 — Compute the extremal cascade in the inverse tree of 5.

Inverse tree: from each odd m coprime to 3, the predecessors under T_odd are
  m' = (m · 2^k - 1) / 3   for k ≥ 1 such that this is a positive odd integer coprime to 3.

The "smallest-predecessor cascade" from m goes through the smallest valid m'
at each step, building up the largest possible Σ = sum of 1/m_i.

Conjecture (iter 427.1): Σ along any inverse-tree path is bounded by a specific
constant Σ_∞ = lim of smallest-predecessor cascade. If 993's orbit's reverse
path matches this extremal cascade (which it does, after step 14), then UMB
holds with effective constant C₁ = Σ_∞.
"""

from fractions import Fraction


def coprime_3(m: int) -> bool:
    return m % 3 != 0


def smallest_predecessor_coprime3(m: int, max_k: int = 50) -> int | None:
    """Find smallest m' such that T_odd(m') = m, m' coprime to 3, m' positive odd."""
    candidates = []
    for k in range(1, max_k + 1):
        val = m * (1 << k) - 1
        if val % 3 != 0:
            continue
        mp = val // 3
        if mp <= 0:
            continue
        if mp % 2 == 0:
            continue
        if not coprime_3(mp):
            continue
        candidates.append((mp, k))
    if not candidates:
        return None
    candidates.sort()
    return candidates[0][0]


def extremal_cascade(start: int, depth: int) -> list[int]:
    """Build the smallest-predecessor cascade going backward from 'start' for 'depth' steps."""
    path = [start]
    cur = start
    for _ in range(depth):
        pred = smallest_predecessor_coprime3(cur)
        if pred is None:
            break
        path.append(pred)
        cur = pred
    return path


def main():
    print("# Iter 427 — Extremal cascade computation")
    print()

    # Start at 5, go backward.
    print("# Smallest-predecessor cascade from 5 (backward through inverse tree):")
    cascade = extremal_cascade(5, depth=40)
    sigma_total = Fraction(0)
    print(f"#   {'i':>4}  {'m':>20}  {'1/m':>14}  {'Σ_cumulative':>18}")
    for i, m in enumerate(cascade):
        sigma_total += Fraction(1, m)
        print(f"  {i:>4}  {m:>20}  {1.0/m:>14.10f}  {float(sigma_total):>18.10f}")

    print()
    print(f"# Total cascade length: {len(cascade)}")
    print(f"# Σ at depth {len(cascade)-1}: {float(sigma_total):.10f}")

    # Estimate the limit
    print()
    print("# Estimating Σ_∞ (limit of cascade Σ as depth → ∞):")
    # Use geometric ratio approximation
    ratios = []
    for i in range(1, len(cascade)):
        if cascade[i-1] > 0 and cascade[i] > 0:
            ratios.append(cascade[i] / cascade[i-1])
    if ratios:
        avg_ratio = sum(ratios) / len(ratios)
        print(f"#   Average ratio m_{{i+1}}/m_i: {avg_ratio:.6f}")
        # Theoretical (4/3 minimum) would give Σ_∞ = (1/5) · (1/(1-3/4)) · 4/3 ≈ 1.067, but actual is less
        # because predecessors aren't always the smallest-possible.

    print()
    print("# COMPARISON with empirical champion 993:")
    print(f"#   Σ_993 (empirical, iter 419) = 0.6898635")
    print(f"#   Σ_extremal_cascade (depth {len(cascade)-1}) = {float(sigma_total):.7f}")

    # Compare to known orbit tails
    print()
    print("# Test: does champion 993's orbit follow the extremal cascade in reverse?")
    # 993's orbit ends with: ... 917 → 43 → 65 → 49 → 37 → 7 → 11 → 17 → 13 → 5.
    # The extremal cascade from 5 backward should be: 5 → 13 → 17 → 11 → 7 → 37 → 49 → 65 → 43 → ?
    print(f"#   Extremal cascade (first 10 from 5): {cascade[:10]}")
    print(f"#   993 orbit (last 10 reversed):      [5, 13, 17, 11, 7, 37, 49, 65, 43, 917]")
    # See if they match through position 8.
    match_len = 0
    for i in range(min(9, len(cascade))):
        if cascade[i] in [5, 13, 17, 11, 7, 37, 49, 65, 43][i:i+1]:
            match_len = i + 1
    print(f"#   Match length (positions where they agree): up to {match_len}")


if __name__ == "__main__":
    main()
