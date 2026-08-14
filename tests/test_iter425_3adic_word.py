"""
Iter 425 — Empirical test of the 3-adic word equidistribution (Paradigm C).

The 3-adic word of an orbit is the sequence (w_0, w_1, ...) where
  w_i := m_i mod 3   ∈   {1, 2}    (since m_i is eventually coprime to 3).

Transition rule (iter 424, Paradigm C):
  w_{i+1} = (-1)^{v_i}  (mod 3),
  where v_i = number of halvings after the i-th odd step.

Tao heuristic predicts:
  P(v_i even) = 1/3,  P(v_i odd) = 2/3.
Hence
  P(w_{i+1} = 1) = 1/3,  P(w_{i+1} = 2) = 2/3.

**Conjecture 424.3**: Every orbit (not just μ-a.e.) satisfies this distribution
in the limit ν_3 → ∞.

This test computes the actual frequency of w = 1 vs w = 2 across orbits, both
* per-orbit (POINTWISE equidistribution, the strong form)
* aggregated (μ-a.e. equidistribution, what Tao 2019 gives)
"""

import sys
from collections import Counter


def odd_part_with_v(m: int) -> tuple[int, int]:
    """Return (odd_part, v) where v = number of halvings."""
    v = 0
    while m % 2 == 0:
        m //= 2
        v += 1
    return m, v


def orbit_3adic_word(n: int) -> tuple[list[int], list[int]]:
    """Return (w_sequence, v_sequence) for the orbit of n."""
    if n < 1:
        return [], []
    m, _ = odd_part_with_v(n)
    ws = []
    vs = []
    while m != 1:
        # Skip values divisible by 3 (only happen if n was divisible by 3 initially)
        if m % 3 != 0:
            ws.append(m % 3)
        # Next odd
        next_val, v = odd_part_with_v(3 * m + 1)
        vs.append(v)
        m = next_val
    return ws, vs


def main():
    N_MAX = 1_000_000
    print(f"# Iter 425 — 3-adic word equidistribution test on [1, {N_MAX}]")
    print()
    print("# Tao heuristic prediction:")
    print("#   P(v even) = 1/3 ≈ 0.3333")
    print("#   P(v odd)  = 2/3 ≈ 0.6667")
    print("#   ⟹ P(w = 1) = 1/3,  P(w = 2) = 2/3")
    print()

    # Aggregate counters
    total_w_counts = Counter()
    total_v_parity = Counter()
    # Per-orbit deviation from expected
    deviations_w1 = []
    deviations_v_parity = []

    sample_size = 0
    for n in range(1, N_MAX + 1, 2):  # odd only by scale invariance
        if n % 3 == 0:
            continue  # skip 3-multiples (their first m may be 0 mod 3)
        ws, vs = orbit_3adic_word(n)
        if len(ws) < 5:
            continue  # too short to be informative

        total_w_counts.update(ws)
        v_parities = [v % 2 for v in vs]
        total_v_parity.update(v_parities)

        # Per-orbit: how close is w=1 frequency to 1/3?
        f_w1 = ws.count(1) / len(ws)
        deviations_w1.append((n, f_w1, len(ws)))

        f_v_even = v_parities.count(0) / len(vs)
        deviations_v_parity.append((n, f_v_even, len(vs)))

        sample_size += 1

        if n % 200001 == 1:
            print(f"  processed n up to {n}, sample = {sample_size}", file=sys.stderr, flush=True)

    print(f"# Sample: {sample_size} orbits (odd n coprime to 3 in [1, {N_MAX}])")
    print()

    # Aggregate frequencies
    total_w = sum(total_w_counts.values())
    total_v = sum(total_v_parity.values())
    print("# Aggregate w distribution:")
    print(f"  P(w=1) = {total_w_counts[1]/total_w:.6f}  (predicted 1/3 = 0.3333)")
    print(f"  P(w=2) = {total_w_counts[2]/total_w:.6f}  (predicted 2/3 = 0.6667)")
    print()
    print("# Aggregate v-parity distribution:")
    print(f"  P(v even) = {total_v_parity[0]/total_v:.6f}  (predicted 1/3)")
    print(f"  P(v odd)  = {total_v_parity[1]/total_v:.6f}  (predicted 2/3)")
    print()

    # Per-orbit deviation analysis
    print("# Per-orbit deviation of P(w=1) from 1/3 (Conjecture 424.3 = uniformly small):")
    devs = [abs(f - 1/3) for _, f, _ in deviations_w1]
    devs.sort(reverse=True)
    print(f"  Max deviation:    {devs[0]:.6f}")
    print(f"  99th percentile:  {devs[len(devs)//100]:.6f}")
    print(f"  Mean deviation:   {sum(devs)/len(devs):.6f}")
    print(f"  Median deviation: {devs[len(devs)//2]:.6f}")
    print()

    # How deviation scales with orbit length
    print("# Deviation vs orbit length (longer orbits should have smaller deviation):")
    by_length = {}
    for n, f, L in deviations_w1:
        bucket = (L // 10) * 10
        by_length.setdefault(bucket, []).append(abs(f - 1/3))
    print(f"  {'orbit len':>12} {'mean dev':>12} {'max dev':>12} {'count':>8}")
    for L in sorted(by_length.keys()):
        ds = by_length[L]
        if len(ds) > 50:
            print(f"  {L:>12} {sum(ds)/len(ds):>12.6f} {max(ds):>12.6f} {len(ds):>8}")
    print()

    # Worst offenders
    print("# Orbits with largest deviation from P(w=1) = 1/3 (top 10):")
    dev_with_n = [(abs(f - 1/3), n, f, L) for n, f, L in deviations_w1]
    dev_with_n.sort(reverse=True)
    for d, n, f, L in dev_with_n[:10]:
        print(f"  n={n:>7}, len={L:>4}, P(w=1)={f:.4f}, deviation={d:.4f}")

    # Histogram of deviations
    print()
    print("# Distribution of per-orbit deviations |P(w=1) - 1/3|:")
    bins = [0, 0.01, 0.02, 0.05, 0.10, 0.20, 0.30, 1.0]
    bin_counts = [0] * (len(bins) - 1)
    for d in devs:
        for i in range(len(bins) - 1):
            if bins[i] <= d < bins[i+1]:
                bin_counts[i] += 1
                break
    for i, c in enumerate(bin_counts):
        print(f"  [{bins[i]:.2f}, {bins[i+1]:.2f}]: {c:>8} ({100*c/len(devs):>5.2f}%)")


if __name__ == "__main__":
    main()
