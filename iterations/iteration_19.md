# Itération 19 — Preuve par contradiction d'orbite divergente

## Plan analytique

Supposons par l'absurde qu'il existe n₀ tel que T^k(n₀) → +∞.

Notons {a_j} la sous-suite des termes impairs de l'orbite (a_j ≥ 1), et e_j ∈ ℕ_{≥1} les exposants pairs tels que
  a_{j+1} · 2^{e_j} = 3 a_j + 1.

Itérant J fois depuis a_0 = n₀ (supposé impair WLOG) :
  a_J · 2^{E_J} = 3^J · a_0 + R_J ,  E_J = Σ_{j=0}^{J-1} e_j ,  R_J = Σ_{j=0}^{J-1} 3^{J-1-j} 2^{e_{j+1}+…+e_{J-1}}

L'hypothèse d'orbite divergente : a_J → +∞.

Donc 2^{E_J} · a_J ≥ 3^J · a_0, d'où
  a_J ≥ 3^J · a_0 / 2^{E_J}

et la divergence force 3^J / 2^{E_J} → +∞, soit E_J / J < log₂ 3 = log 3 / log 2 asymptotiquement.

## Borne par Baker (analytique)

Théorème de Baker (1966) effectif (Mignotte 1976, Laurent–Mignotte–Nesterenko 1995) :
  | J log 3 − E_J log 2 | ≥ C / max(J, E_J)^B
pour des constantes effectives C > 0, B ≈ 13.

Donc |E_J / J − log₂ 3| ≥ C / (J · max(J, E_J)^B).

Pour orbite divergente : E_J/J → λ < log₂ 3, donc log₂ 3 − E_J/J ≥ δ > 0 asymptotiquement, ce qui est *compatible* avec Baker (qui n'exclut que l'égalité quasi parfaite). Donc Baker **n'exclut pas** une orbite divergente avec E/J inférieur strict à log₂ 3.

## Le verrou analytique

On a deux objets :
- 2^{E_J} · a_J ≥ 3^J a_0 : croissance de a_J par en bas.
- a_J ≤ (3 a_J + 1) / 2 < 2 a_J : donc 2^{E_J} · a_J ≤ 2 · 3^J · a_0 + (terme géométrique) : croissance par en haut.

Les deux bornes encadrent strictement la trajectoire, mais aucune ne force a_J borné en J.

## Verdict : ÉCHEC

La méthode par contradiction se ferme uniquement si on peut **comparer** les deux côtés de l'inégalité 3^J a_0 ≤ 2^{E_J} a_J ≤ 2 · 3^J a_0 + O(3^J). Cela donne :
  3^J a_0 ≤ 2^{E_J} a_J ≤ C · 3^J · a_0
donc 1 ≤ 2^{E_J} a_J / (3^J a_0) ≤ C — borné !

**Mais a_J peut croître indéfiniment** : si E_J/J = log₂ 3 strictement, alors 2^{E_J}/3^J = 1 et a_J = a_0 · 1 = constante. Si E_J/J < log₂ 3, alors 2^{E_J}/3^J → 0 et a_J → ∞.

L'analytique borne le quotient, pas chacun des facteurs. Aucune contradiction directe ne se forme.

## À retenir

Cette ligne montre **précisément où la difficulté loge** : entre les bornes 3^J/2^{E_J} (croissance multiplicative) et le poids résiduel R_J, il y a un degré de liberté qu'aucune théorie des nombres effective ne contraint suffisamment.

## Prochaine direction

Itération 20 : tentative finale — utiliser le théorème de Roth (1955) à la place de Baker. Roth donne |α − p/q| ≥ C/q^{2+ε} pour α irrationnel algébrique. Appliqué à α = log₂ 3, on borne l'écart à p/q par un exposant proche de 2 — bien meilleur que Baker (~13). Mais Roth est ineffective.