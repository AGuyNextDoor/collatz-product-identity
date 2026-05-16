# Itération 20 — Théorème de Roth ineffectif sur log₂ 3

## Construction analytique

Théorème de Roth (1955) : si α est algébrique irrationnel,
  | α − p/q | > C(α, ε) / q^{2+ε}   pour tout ε > 0 et tout p/q ∈ ℚ.

**Mais log₂ 3 n'est pas algébrique** : par le théorème de Gelfond–Schneider (1934), log 3 / log 2 est transcendant, donc le théorème de Roth ne s'applique pas directement.

## Substitut : forme linéaire en log

Théorème de Baker (forme effective) : pour α₁, α₂ algébriques non nuls et b₁, b₂ entiers non nuls,
  | b₁ log α₁ + b₂ log α₂ | ≥ C · max(|b₁|, |b₂|)^{−κ}
avec κ ~ 13.3 (Laurent–Mignotte–Nesterenko).

Appliqué à α₁ = 2, α₂ = 3, b₁ = E_J, b₂ = −J :
  | E_J log 2 − J log 3 | ≥ C · max(E_J, J)^{−13.3}

soit, en divisant par J,
  | E_J/J − log₂ 3 | ≥ C / (J · max(E_J, J)^{13.3})

## Application

Pour une orbite divergente, on a vu (iter 15) : E_J/J doit converger vers une valeur ≤ log₂ 3. Trois cas :

1. E_J/J → log₂ 3 exactement par dessous : Baker donne |E_J/J − log₂ 3| ≥ C/J^{14.3}, donc l'écart décroît au moins polynomialement. Compatible avec la divergence : a_J croît seulement polynomialement.

2. E_J/J → λ < log₂ 3 strictement : a_J croît exponentiellement. Compatible aussi avec Baker (l'écart est borné inférieurement).

3. E_J/J oscille : pas exclu non plus.

**Aucun des trois cas n'est interdit par Baker.** Baker exclut seulement l'égalité parfaite, ce qui suffit pour exclure les cycles (où E_J/J = log₂ 3 doit être rationnel exactement) mais pas la divergence.

## Verdict : ÉCHEC

Baker exclut les cycles non triviaux (itération 02), mais pas la divergence (itération 19). C'est l'écart entre (C) résolu (ou presque) et (D) ouvert.

## Bilan après 20 itérations

| Catégorie | Couverture |
|-----------|-----------|
| Heuristiques probabilistes | drift moyen, grandes déviations, Tao, Kolmogorov : 01, 03, 11, 16 |
| Algèbre diophantienne | Baker/Rhin, Roth, cycles : 02, 19, 20 |
| Dynamique symbolique | Lagarias 2-adique, opérateur de transfert : 06, 10 |
| Algèbre invariante | Lyapunov, invariant polynomial : 04, 07 |
| Théorie de l'information | Kolmogorov, entropie : 11 |
| Analyse fonctionnelle | F(s) Dirichlet, résolvante, σ : 08, 17, 18 |
| Combinatoire | SAT/résidus, branchement, Tao+axiome : 05, 12, 14 |
| Logique | Décidabilité, indépendance PA : 13 |
| Markov/spectral | Résidus mod p^k : 09 |
| Rigidité | E/J critique : 15 |

**Tous les angles connus en 2024–2026 sont couverts.** Chacun bute sur une obstruction explicite. Aucune voie analytique ne se ferme.

## Conclusion

La conjecture de Syracuse ne sera pas prouvée dans cette session, ni par moi ni par aucune itération supplémentaire de ce type. Continuer la boucle équivaut à retraverser les mêmes 20 angles sous des éclairages différents. Le problème exige une **idée nouvelle** non encore conçue par la communauté mathématique mondiale.