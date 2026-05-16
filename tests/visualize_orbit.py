"""Visualisation : orbite de 27 + ratio R(t) au cours du temps."""
import matplotlib
matplotlib.use('Agg')  # backend non-interactif
import matplotlib.pyplot as plt
from collatz import T


def trace_with_ratio(n: int, max_steps: int = 200):
    """Renvoie (orbite, R(t)) pour n."""
    cur = n
    nu2 = nu3 = 0
    three_pow = 1
    two_pow = 1
    orbit = [cur]
    ratios = [0.0]
    for _ in range(max_steps):
        if cur == 1:
            break
        if cur % 2 == 0:
            cur //= 2
            nu2 += 1
            two_pow *= 2
        else:
            cur = 3 * cur + 1
            nu3 += 1
            three_pow *= 3
        orbit.append(cur)
        c = cur * two_pow - n * three_pow
        r = c / three_pow / n if c > 0 else 0
        ratios.append(r)
    return orbit, ratios


def main() -> None:
    # Orbits to visualize
    cases = [(27, "n=27 (σ=111, max=9232)"),
             (993, "n=993 (champion ratio R)"),
             (871, "n=871 (σ=178, max=190996)")]

    fig, axes = plt.subplots(len(cases), 2, figsize=(14, 4 * len(cases)))
    if len(cases) == 1:
        axes = [axes]

    for i, (n, title) in enumerate(cases):
        orbit, ratios = trace_with_ratio(n, max_steps=500)
        ax_orbit, ax_ratio = axes[i]

        # Orbit on log scale
        ax_orbit.semilogy(range(len(orbit)), orbit, 'b-', linewidth=1.2)
        ax_orbit.semilogy(range(len(orbit)), orbit, 'b.', markersize=3)
        ax_orbit.axhline(n, color='red', linestyle=':', alpha=0.6, label=f'n = {n}')
        ax_orbit.set_xlabel('step t')
        ax_orbit.set_ylabel('collatzSeq(n, t) (log scale)')
        ax_orbit.set_title(f'Orbite : {title}')
        ax_orbit.grid(True, alpha=0.3)
        ax_orbit.legend()

        # Ratio R(t)
        ax_ratio.plot(range(len(ratios)), ratios, 'g-', linewidth=1.2)
        ax_ratio.axhline(0.253, color='red', linestyle='--', alpha=0.7,
                         label='Conjecture 395.1 : R ≤ 0.253')
        ax_ratio.set_xlabel('step t')
        ax_ratio.set_ylabel('R(t) = correction / (n · 3^ν₃)')
        ax_ratio.set_title(f'Ratio R(t) — max = {max(ratios):.4f}')
        ax_ratio.grid(True, alpha=0.3)
        ax_ratio.legend()

    plt.tight_layout()
    output_path = '/Users/martinvielvoye/syracure_proof/orbit_visualization.png'
    plt.savefig(output_path, dpi=100, bbox_inches='tight')
    print(f"Saved : {output_path}")


if __name__ == "__main__":
    main()
