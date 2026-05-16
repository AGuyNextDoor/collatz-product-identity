# Itération 228 — Méthodologies AI/Math 2025 et formalisation Lean

## Sources consultées

Sept papiers/systèmes récents sur la recherche autonome en mathématiques par IA :

1. **Aletheia** (arXiv 2602.10177, 2026) — agent autonome sur problèmes Erdős, scale 2^25-2^32. Itère hypothèse → test → raffinement.
2. **AlphaProof** (Nature 2025) — RL + Lean, médaille d'argent IMO 2024. Bat les benchmarks algèbre/théorie des nombres.
3. **AlphaGeometry 2** (DeepMind 2024) — hybride LLM + moteur symbolique.
4. **Ax-Prover** (arXiv 2510.12787, octobre 2025) — multi-agent + Lean via MCP, ouvre l'algèbre abstraite et la théorie quantique.
5. **HILBERT** — orchestre raisonneur LLM + prouveur LLM + vérificateur + récupérateur sémantique.
6. **Goedel-Prover** (arXiv 2502.07640) — SOTA proof automation, 95.08 % miniF2F.
7. **DeepSeek-Prover-V2** (mai 2025) — pipeline récursif basé DeepSeek-V3.
8. **APOLLO** (arXiv 2505.05758) — collaboration LLM-Lean.

Notamment : un problème d'Erdős ouvert depuis ~30 ans a été résolu par Lean+IA en 2024-2025.

## Améliorations méthodologiques identifiées

| Technique | État chez moi | À appliquer |
|-----------|---------------|-------------|
| Génération de preuves par étapes (tactic-level, pas whole-proof) | partiel (iter 226 par classe résiduelle) | ✓ déjà ok |
| Recherche par arbre (MCTS, BFS) sur l'espace des preuves | non utilisé | À tester |
| Vérification formelle Lean | non utilisé | **À tenter maintenant** |
| Hybride LLM + moteur symbolique | partiel (SymPy) | renforcer |
| Décomposition en sous-buts / lemmes (modular) | partiel | ✓ déjà ok |
| Auto-formalisation des problèmes | non | hors-scope court terme |
| RL sur tentatives de preuve | non | hors-scope (coûteux) |

## Application : esquisse Lean du résultat iter 226

Si je formalise mon iter 226 en Lean, le théorème devient *machine-vérifiable* (et non plus argument informel).

```lean
import Mathlib.Tactic

namespace Collatz

def T₂ : ℕ → ℕ
  | 0 => 0
  | n+1 => if (n+1) % 2 = 0 then (n+1) / 2 else (3 * (n+1) + 1) / 2

/-- Pour le résidu r=3 mod 16, après 4 étapes T₂ on a a·q + b avec a=9 < 16. -/
theorem descent_r3_mod16 (q : ℕ) (h : q ≥ 0) :
    T₂ (T₂ (T₂ (T₂ (16 * q + 3)))) = 9 * q + 2 := by
  sorry  -- À prouver pas à pas avec simp et arithmétique

theorem descent_r3 (q : ℕ) (h : 16 * q + 3 ≥ 1) :
    (T₂^[4]) (16 * q + 3) < 16 * q + 3 := by
  rw [show (T₂^[4]) (16 * q + 3) = 9 * q + 2 from descent_r3_mod16 q h]
  omega
```

(Cette esquisse est conceptuelle ; pour la rendre vraiment exécutable il faudrait
résoudre `descent_r3_mod16` par simplification arithmétique sur les `if`, ce qui
demande du soin Lean.)

## Pourquoi je ne formalise pas en Lean *complètement* maintenant

(i) Pas de Lean installé dans cet environnement.
(ii) Temps de cycle interactif : itérer Lean+Mathlib est long sans environnement déjà setup.
(iii) Le théorème iter 226 est déjà prouvé par calcul symbolique en Python ; le porter à
    Lean est un travail de formalisation, pas de découverte.

## Verdict

(α) **Méthodologie améliorée** par lecture des papiers : prochaine étape réaliste = formaliser iter 226 en Lean comme livrable.

(β) **Aucune méthodologie de la littérature 2024-2025 ne ferme Collatz**. AlphaProof bat l'IMO mais Collatz reste ouvert. La barrière mathématique persiste.

(γ) **Application immédiate** : la stratégie "preuves partielles formellement vérifiables" est le bon mode pour cette boucle ; itérations 226-227 l'illustrent.

## Sources

- [Aletheia: Towards Autonomous Mathematics Research (arXiv 2602.10177)](https://arxiv.org/abs/2602.10177)
- [AlphaProof Nature 2025](https://www.nature.com/articles/s41586-025-09833-y)
- [Ax-Prover (arXiv 2510.12787)](https://arxiv.org/abs/2510.12787)
- [APOLLO (arXiv 2505.05758)](https://arxiv.org/html/2505.05758v1)
- [Goedel-Prover (arXiv 2502.07640)](https://arxiv.org/abs/2502.07640)
- [Lean Copilot (arXiv 2404.12534)](https://arxiv.org/abs/2404.12534)
- [Recursively Building Formal Proofs (arXiv 2509.22819)](https://arxiv.org/pdf/2509.22819)
- [Mathematics with LLMs as provers and verifiers (arXiv 2510.12829)](https://arxiv.org/pdf/2510.12829)

ÉCHEC pour Collatz. **Méthodologie de boucle améliorée**.
