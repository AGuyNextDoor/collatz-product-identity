# Itération 37 — Marche quantique sur l'orbite de Syracuse

## Construction

Espace de Hilbert : H = ℓ²(ℕ) avec base canonique {|n⟩}.

Opérateur de Syracuse quantifié :
  U_T |n⟩ = |T(n)⟩

U_T n'est pas unitaire (non-injectif sur les pairs et les impairs).

Quantification symétrique :
  V := S_pair + S_impair où
    S_pair |2n⟩ = |n⟩, S_pair |2n+1⟩ = 0
    S_impair |2n+1⟩ = |3(2n+1)+1⟩, S_impair |2n⟩ = 0

V = U_T sur base, mais V n'est pas unitaire ni isométrique (V|2⟩ = |1⟩, V|3⟩ = |10⟩, V|6⟩ = |3⟩, donc V*|1⟩ = |2⟩ mais pas |3⟩...).

## Quantization à la Szegedy

Doubler l'espace : H ⊗ H, et définir un opérateur unitaire W avec spectre relié à V. Outil : Szegedy quantization de chaînes de Markov.

V agit comme une chaîne déterministe (matrice de permutation des indices). Sa quantization de Szegedy donne un opérateur unitaire W sur H ⊗ H dont les valeurs propres encodent les "temps de hitting" classiques.

**Résultat (Szegedy 2004)** : pour une chaîne ergodique avec trou de matrice ε, le quantum walk atteint un état cible en O(1/√ε) au lieu de O(1/ε).

Application à Syracuse : si la dynamique classique converge en O(log n) (vrai empiriquement), la version quantique converge en O(√(log n)).

**Mais** : Szegedy fournit un *speed-up* sur la convergence classique — il **n'établit pas** la convergence elle-même. Si V ne converge pas, W ne convergera pas non plus.

## Verdict : ÉCHEC

La quantization ne crée pas la convergence. Elle l'accélère si elle existe.

## Prochaine direction

Itération 38 : approche par **busy beaver / complexité algorithmique** — montrer que la fonction "σ(n) = temps d'arrêt" est calculable mais non-récursive en n.