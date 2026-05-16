"""Génère les fichiers Lean Block11..Block100 pour pousser à 10^8."""
import os

target_dir = "/Users/martinvielvoye/syracure_proof/CollatzProofs/CollatzProofs/Blocks"


def block_template(k: int) -> str:
    """Génère le fichier pour le bloc k, couvrant n ∈ [(k-1)·10⁶+1, k·10⁶]."""
    low = (k - 1) * 1_000_000 + 1
    high = k * 1_000_000
    return f"""/-
Block {k:02d} : n ∈ [{(k-1)}·10⁶+1, {k}·10⁶].
Generated automatically by tests/generate_blocks.py
-/
import CollatzProofs.VerifiedRange
import Mathlib.Tactic

namespace Collatz

set_option maxRecDepth 2000000 in
theorem block_{k:02d}_verified :
    ∀ n ∈ Finset.range {high + 1}, n ≥ {low} → reachesOneIn n 2000 = true := by
  native_decide

end Collatz
"""


def main():
    created = []
    for k in range(11, 101):  # blocs 11 à 100
        path = os.path.join(target_dir, f"Block{k:02d}.lean")
        if os.path.exists(path):
            continue
        with open(path, "w") as f:
            f.write(block_template(k))
        created.append(k)
    print(f"Created {len(created)} block files : Block{created[0]:02d} to Block{created[-1]:02d}")


if __name__ == "__main__":
    main()
