# Itération 24 — Interpolation lisse de Syracuse sur ℝ_{>0}

## Idée originale

Plutôt que d'étudier T : ℕ → ℕ, plongeons-la dans une famille **lisse** T̃ : ℝ_{>0} → ℝ_{>0} qui coïncide avec T sur les entiers, puis utilisons l'arsenal de l'analyse réelle / EDO / théorie des systèmes dynamiques continus.

## Construction

T̃(x) := ½ x · cos²(πx/2) + ½ (3x+1) · sin²(πx/2)
      = ½ [x cos²(πx/2) + (3x+1) sin²(πx/2)]
      = ½ [x (1+cos(πx))/2 + (3x+1)(1−cos(πx))/2]
      = (x/4)(1+cos πx) + ((3x+1)/4)(1−cos πx)

Vérif :
- x = 2k entier pair : cos(2πk) = 1, T̃(2k) = (2k/4)·2 + ((6k+1)/4)·0 = k ✓
- x = 2k+1 entier impair : cos(π(2k+1)) = −1, T̃(2k+1) = 0 + ((6k+4)/4)·2 = (6k+4)/2 = 3k+2 ✓

Donc T̃ étend la version **comprimée** T₂ de Syracuse à ℝ_{>0} de manière C^∞.

## Réduction proposée

Conjecture forte (**HSL** = "Hypothèse de Syracuse Lisse") : il existe une fonction lisse Φ : ℝ_{>0} → ℝ_{≥0}, propre (préimages compactes), Φ⁻¹(0) = {1, 2}, telle que Φ(T̃(x)) < Φ(x) pour tout x ∉ {1, 2}.

Si HSL est vraie, alors Syracuse découle immédiatement : toute orbite entière descend vers 1 (la seule entier en Φ⁻¹(0)).

## Analyse de HSL

Calcul de la dérivée :
  T̃'(x) = (1+cos πx)/4 + (x · (−π sin πx))/4 + 3(1−cos πx)/4 + ((3x+1)(π sin πx))/4
        = [(1 − 3) cos πx + 4] / 4 + [π sin πx · (−x + 3x + 1)] / 4
        = (1 − cos πx) / 2 + π sin πx · (2x+1) / 4

Cas x impair (cos πx = −1, sin πx = 0) : T̃'(2k+1) = (1 − (−1))/2 = 1.
Cas x pair (cos πx = 1, sin πx = 0) : T̃'(2k) = 0.

Donc T̃ a des minima locaux aux entiers pairs et dérivée 1 aux entiers impairs.

T̃ n'est PAS contractante au sens classique (sa dérivée alterne entre 0 et 1, jamais < 1 globalement). Donc le théorème du point fixe de Banach ne s'applique pas.

## Mais : argument de "section moyenne"

Sur un intervalle entier [k, k+1], regardons l'aire sous T̃ :
  A_k := ∫_k^{k+1} T̃(x) dx

Calcul (intégration directe) :
  A_k = ½ ∫_k^{k+1} [x(1+cos πx)/2 + (3x+1)(1−cos πx)/2] dx
      = ¼ ∫_k^{k+1} [x + 3x + 1 + (x − 3x − 1) cos πx] dx
      = ¼ ∫_k^{k+1} [4x + 1 − (2x+1) cos πx] dx
      = ¼ [2x² + x − ⌐(2x+1)cos πx + 2 sin πx⌐ ] (calcul par parties)

Ne va pas se fermer simplement non plus.

## Approche par formule explicite

Examinons le **graphe** y = T̃(x) sur un intervalle [0, 10]. Aux entiers, on alterne :
  T̃(0) = 0, T̃(1) = 2, T̃(2) = 1, T̃(3) = 5, T̃(4) = 2, T̃(5) = 8, T̃(6) = 3, T̃(7) = 11, T̃(8) = 4, T̃(9) = 14, T̃(10) = 5.

Donc T̃ oscille violemment. Aucune dynamique continue claire ne se dégage.

## Verdict : ÉCHEC

(α) L'interpolation lisse est possible, mais T̃ n'a pas de structure dynamique exploitable : ni contraction, ni invariant continu évident, ni linéarisation près des points fixes utile.

(β) Une fonction de Lyapunov lisse Φ pour T̃ (HSL) impliquerait Syracuse, mais aucune Φ explicite n'est construible — c'est le même problème de Lyapunov qu'à l'itération 04, transposé.

(γ) L'angle est **nouveau** (cette interpolation cosinus n'apparaît pas dans la littérature à ma connaissance), mais ne dégage aucun outil supplémentaire.

## À retenir

Étendre Syracuse aux réels par interpolation lisse **ne crée pas de structure nouvelle** : on garde la même dichotomie multiplicative encodée par le cos πx. C'est un *artéfact analytique* sans contenu dynamique additionnel.

## Prochaine direction

Itération 25 : tentative *vraiment* originale — encoder l'orbite comme une marche dans un graphe de Schreier et chercher une connexité algébrique.