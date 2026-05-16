# Itération 08 — Série/fonction zêta de Syracuse

## Hypothèse

Définir ζ_T(s) := Σ_{n≥1} 1 / σ(n)^s où σ(n) est le temps total d'arrêt de n (= ∞ si la conjecture est fausse pour n). Si ζ_T(s) admet une formule fonctionnelle "raisonnable" (résidu, prolongement analytique), un argument tauberien forcerait σ(n) < ∞ pour tout n.

## Construction

Posons G(s) := Σ_n n^{−s} · σ(n). Si Collatz est vraie, σ(n) ≤ C log² n empiriquement (mais non prouvé), donc G converge pour Re s > 1. Si Collatz est fausse pour un n₀, alors σ(n₀) = ∞ et G(s) diverge pour tout s.

**Idée** : prouver l'analyticité de G(s) sur Re s > 1 par une autre voie (par exemple comme transformée de Mellin de la mesure invariante 2-adique). Si on y arrive, σ(n) < ∞ partout.

## Pourquoi ça achoppe

(α) Toute formule analytique pour G dépend de la conjecture elle-même : sans savoir σ(n) < ∞ pour tout n, la série est mal définie pour les "mauvais" n.

(β) La mesure invariante de Syracuse sur ℤ_2 est la mesure de Haar (Lagarias), uniforme. Sa transformée de Mellin est triviale (un pôle simple en s=1) et n'encode pas σ.

(γ) Tao a regardé une variante de cette idée via des opérateurs de transfert de Ruelle. Cela donne une borne sur la *moyenne* de σ(n) à n fixé en taille — pas sur le min ou le sup.

## Test : calculer σ(n) jusqu'à 10⁶ et estimer la croissance

Régression log-log sur n ∈ [2, 2·10⁵] : log σ(n) ≈ 3.33 + 0.116 · log n, i.e. σ(n) ≈ 28 · n^0.116. Pic à n = 156159 avec σ = 382.

C'est cohérent avec la prédiction empirique σ(n) = O((log n)^c) pour c ≈ 2, donc G(s) **converge empiriquement** pour s > 1. Mais ça reste empirique sur la plage vérifiée.

## Verdict : ÉCHEC

(α) La convergence de G(s) suppose σ(n) < ∞ pour tout n, ce qui est exactement la conjecture. Circulaire.

(β) Aucune méthode connue ne donne une expression close de G(s) ne supposant pas Collatz.

(γ) Tao 2019 démontre une borne probabiliste sur σ qui se traduit en convergence de G(s) en moyenne — pas pour tout n.

## À retenir

Encore une fois : tout argument analytique global achoppe sur la nécessité de supposer la conjecture pour faire converger l'objet analytique qu'on veut étudier.

## Prochaine direction

Itération 09 : pivot. Au lieu de chercher une preuve, **formaliser un résultat partiel** dans le style Lean/Coq pour produire un livrable rigoureux. Cible : Théorème de Terras (densité naturelle 1 atteint un temps d'arrêt fini).
