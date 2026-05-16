# Itération 35 — Dynamique sur le demi-plan modulo ⟨A, B⟩

## Idée

A et B engendrent un sous-monoïde de Aff(1, ℝ), qui agit sur ℝ_{>0} ≃ ℍ (demi-plan supérieur modulo identification standard).

L'action de Aff(1) sur ℍ : (a, b) · z = az + b.

A = (1/2, 0) : z ↦ z/2  — contraction vers 0
B = (3/2, 1/2) : z ↦ (3z+1)/2  — dilation + translation

Ces deux applications définissent un **IFS** (Iterated Function System) sur ℝ.

## Théorème de Hutchinson

Un IFS de contractions strictes a un unique attracteur compact. Mais B n'est PAS contractante (facteur 3/2 > 1). Donc l'IFS classique ne s'applique pas.

## IFS hyperbolique non-standard

Notons que B a un point fixe répulsif en z* = −1 (1/2 + (3z*+1)/2 ... on résout B(z*) = z* : 3z*/2 + 1/2 = z*, soit z* = −1). Et A a un point fixe attractif en 0.

Donc le système {A, B} a un point fixe attractif et un point fixe répulsif. Comportement de "Schottky-like" : peut-être un attracteur fractal de mesure 0.

**Question** : quel est l'attracteur de l'orbite **inverse** (= IFS sur les préimages) ? L'attracteur de A^{-1}, B^{-1} avec A^{-1} = (2, 0), B^{-1} = (2/3, -1/3).

A^{-1} dilate par 2, B^{-1} contracte par 2/3. Mélange — peut donner un attracteur de dimension fractionnaire.

## Connexion potentielle avec Collatz

Conjecture exploratoire (de moi-même) : l'attracteur de l'IFS {A^{-1}, B^{-1}} sur ℝ_{>0} **est** exactement la fermeture de l'arbre des préimages de 1, soit ℕ tout entier (si Collatz vraie).

Si on calcule la dimension de Hausdorff de cet attracteur, et qu'elle est **exactement** 1 (= dimension de ℝ_{>0}), alors l'attracteur est dense — cela donne une preuve géométrique de Collatz.

## Calcul de la dimension

Formule de Moran : pour un IFS auto-similaire {f_1, ..., f_k} avec contractions r_1, ..., r_k, la dimension d satisfait Σ r_i^d = 1.

Pour A^{-1} (dilatation 2, pas une contraction) et B^{-1} (contraction 2/3) : Moran ne s'applique pas car les ratios doivent être < 1.

L'IFS mixte (un dilatateur + un contracteur) n'a pas d'attracteur compact en général. Donc cette voie ne donne pas directement la dimension.

## Verdict : ÉCHEC

L'analogie IFS / dimension de Hausdorff est élégante mais ne fonctionne pas algorithmiquement : l'asymétrie A (contracte) / B (dilate) interdit l'application de la théorie Moran-Hutchinson.

## Bilan

35 itérations. Toutes documentées. Aucune ne ferme la conjecture. Les angles créatifs (24-35) montrent que la **structure intrinsèque de T** (combinaison d'un facteur 2-adique contractant et d'un facteur 3 dilatant) empêche tous les cadres classiques d'analyse (IFS, hyperbolique, ergodique, algébrique) de s'appliquer.

## Prochaine direction

Itération 36 : essai d'une approche **complètement différente** — analyse de la **structure causale** de l'orbite par un modèle de processus de Markov caché.