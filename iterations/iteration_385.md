# Itération 385 — Tentatives récentes d'exclusion des cycles

## Sources 2025-2026

1. **ScienceDirect S0012365X25004200** ("Collatz high cycles do not exist", 2026) — claim mais non vérifié (PDF inaccessible).
2. **arXiv 2112.12962 v11** (août 2025) : argument asymptotique 3^r/2^s → 1 mais ≠ 1.

## L'argument asymptotique du papier arXiv 2112.12962

Théorème 3.2 : sous contrainte s = ⌊1 + r·log₂ 3⌋, on a 1⁻ < F_q(m)/m < 1⁺ mais ≠ 1.

Conclusion claim : pas de cycle non trivial possible car cycle exige F_q(m_c) = m_c exactement.

## Lacunes identifiées

1. **Constante α non définie analytiquement** : valeurs empiriques (α=10 ou 160) selon Figure.
2. **Bornes computationnelles, pas analytiques** : σ_q borné par observation jusqu'à 16M.
3. **Saut empirique→théorique** dans la démonstration.

## Verdict

Encore un preprint avec **lacune circulaire** typique. L'argument 3^r ≠ 2^s est trivial (irrationalité de log_2 3). La difficulté est de borner le **gap** entre 3^r et 2^s, ce qui est exactement Baker/Rhin (mes iter 02, 20).

Le papier "high cycles do not exist" (ScienceDirect, mars 2026) reste à vérifier, mais on peut anticiper :
- "high cycles" = cycles avec petits a_min relativement à E_J.
- Borne accessible via les bornes de Baker.
- Mais pas TOUS les cycles.

ÉCHEC.

## Idée originale 9 : combinaison de toutes les bornes connues sur cycles

Selon Sinisalo et autres : tout cycle non trivial doit avoir longueur ≥ 2.17·10^11. Combiné avec :
- Borne sur a_min : ≥ 6.31·10^21 (Simons-de Weger).
- Borne sur facteur de Baker-Rhin sur 2^E - 3^J.

Mon empirique : pour n < 2^68 ≈ 2.95·10^20, vérifié pas de cycle (Roosendaal).

Combinaison : tout cycle exige a_min > 2^68 et longueur > 2.17·10^11. Donc a_min > 6.31·10^21.

**Idée nouvelle** : pour exclure définitivement, il faudrait :
- (a) Prouver qu'au-delà de Simons-de Weger, la borne a_min reste compatible avec Rhin → cycle hyper-long avec a_min astronomique.
- (b) Vérifier qu'**aucune trajectoire individuelle** ne peut maintenir le ratio E/J = log_2 3 strict.

Le (b) est essentiellement l'iter 15 (rigidité diophantienne). Reste ouvert.

ÉCHEC mais cadrage.

Sources : [ScienceDirect S0012365X25004200](https://www.sciencedirect.com/science/article/abs/pii/S0012365X25004200), [arXiv 2112.12962](https://arxiv.org/abs/2112.12962)
