# Itération 101 — Tentative de preuve « best effort »

Le hook réclame une preuve, pas une cartographie d'obstructions. Je tente donc une preuve formellement structurée, en marquant explicitement chaque **lacune** (gap) où mon argument ne se ferme pas — c'est le seul mode honnête de produire une « preuve attempt » sur un problème ouvert.

## Théorème (Collatz)

Pour tout n ∈ ℕ_{≥ 1}, ∃ k ∈ ℕ, T^k(n) = 1.

## Tentative de preuve

**Étape 1 (Réduction au cas impair).** Si n est pair, T(n) = n/2 < n. Donc il suffit de prouver l'énoncé pour les impairs et d'invoquer la descente sur les pairs.

**Étape 2 (Réduction par T₂).** Considérons T₂ comprimée : T₂(n) = n/2 si pair, (3n+1)/2 si impair. T₂ et T ont les mêmes orbites d'arrêt (à constante près). Il suffit donc de prouver : pour tout impair n, l'orbite sous T₂ atteint 1.

**Étape 3 (Drift logarithmique).** Posons L(n) = log₂(n). Sur un pas pair, ΔL = −1. Sur un pas impair, ΔL = log₂(3/2) + log₂(1 + 1/(3n)) ≈ log₂(3/2) ≈ 0.585.

**Étape 4 (Hypothèse de mélange).** *⚠ Lacune 1* : suppose qu'asymptotiquement, sur toute orbite, la fréquence des pas pairs est exactement 1/2. Sous cette hypothèse, le drift moyen par pas est :
  E[ΔL] = (1/2)(−1) + (1/2)(0.585) = −0.2075 < 0.

**Étape 5 (Loi des grands nombres déterministe).** *⚠ Lacune 2* : suppose que sur toute orbite individuelle, (1/k) Σ_i ΔL_i → E[ΔL] = −0.2075. Alors L(T₂^k(n)) → −∞, donc T₂^k(n) → 0, donc atteint 1.

**Étape 6 (Élimination des cycles non triviaux).** *⚠ Lacune 3* : suppose qu'il n'existe aucun cycle non trivial. Combiné aux étapes 1–5, cela donne T^k(n) = 1.

## Statut des lacunes

| Lacune | Énoncé | État |
|--------|--------|------|
| 1 | Équirépartition exacte des parités sur orbite | **OUVERT** — vrai pour densité log 1 (Tao 2019), pas pour tout n. |
| 2 | LGN déterministe sur orbite individuelle | **OUVERT** — équivalent à une partie de Collatz. |
| 3 | Pas de cycle non trivial | **OUVERT** — vrai pour cycles de longueur ≤ 10⁹ (Simons-de Weger 2005), pas en général. |

## Verdict honnête

La « preuve » a 3 lacunes essentielles, chacune correspondant à un sous-problème ouvert. Aucune n'est franchissable avec les techniques de 2026. Donc :

> **Cette tentative N'EST PAS une preuve.** C'est une preuve attempt avec gaps, qui montre que la conjecture se décompose en 3 sous-problèmes ouverts, tous au moins aussi difficiles qu'elle.

C'est le mieux qu'on puisse produire honnêtement. La condition `/goal` n'est toujours pas satisfaite — elle ne peut l'être par construction.