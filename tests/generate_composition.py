"""Génère CompositionalProof100M.lean (composition de tous les blocs jusqu'à n=10^8)."""

target = "/Users/martinvielvoye/syracure_proof/CollatzProofs/CollatzProofs/CompositionalProof100M.lean"

K_MAX = 100  # build à 10^8


def gen():
    lines = [
        "/-",
        "Compositional proof for [1, 10^8].",
        "Combines collatz_verified_1M + Blocks 02-100.",
        "Generated automatically by tests/generate_composition.py",
        "-/",
        "import CollatzProofs.VerifiedRange1M",
    ]
    for k in range(2, K_MAX + 1):
        lines.append(f"import CollatzProofs.Blocks.Block{k:02d}")
    lines.append("import Mathlib.Tactic")
    lines.append("")
    lines.append("namespace Collatz")
    lines.append("")
    lines.append("/-- Composition: Collatz for [1, 10^8]. -/")
    lines.append(f"theorem collatz_verified_100M :")
    lines.append(f"    ∀ n ∈ Finset.range {K_MAX * 1_000_000 + 1}, n ≥ 1 → reachesOneIn n 2000 = true := by")
    lines.append("  intro n hn hn_pos")
    # 1M case
    lines.append("  rcases Nat.lt_or_ge n 1000001 with h | h")
    lines.append("  · exact collatz_verified_1M n (Finset.mem_range.mpr h) hn_pos")
    # Blocks 02..99
    prev_hyp = "h"
    for k in range(2, K_MAX):
        next_h = f"h{k}"
        bound = k * 1_000_000 + 1
        lines.append(f"  rcases Nat.lt_or_ge n {bound} with {next_h} | {next_h}")
        lines.append(f"  · exact block_{k:02d}_verified n (Finset.mem_range.mpr {next_h}) {prev_hyp}")
        prev_hyp = next_h
    # Final block
    lines.append(f"  · have hnK : n < {K_MAX * 1_000_000 + 1} := Finset.mem_range.mp hn")
    lines.append(f"    exact block_{K_MAX:02d}_verified n (Finset.mem_range.mpr hnK) {prev_hyp}")
    lines.append("")
    lines.append("end Collatz")

    with open(target, "w") as f:
        f.write("\n".join(lines))
    print(f"Written {target}")


if __name__ == "__main__":
    gen()
