# Itération 10 — Opérateur de transfert de Ruelle

## Hypothèse

L'opérateur de transfert L : f ↦ Σ_{T(m)=n} w(m) f(m) avec poids w bien choisi a un spectre dont la valeur propre principale λ₀ < 1 donnerait la contraction.

## Détail

L'inverse de T : pour n donné,
- m = 2n (toujours préimage paire valide)
- m = (n−1)/3 si n ≡ 1 (mod 3) et (n−1)/3 impair

Choisissons w(m) = 2^{−α} si m pair, w(m) = (3/2)^{−α} si m impair. L'opérateur L_α agit sur ℓ²(ℕ, μ).

Le rayon spectral de L_α est donné par la pression topologique :
  P(α) := lim sup (1/n) log Σ_{m≤N} w_α(m, T(m), ..., T^n(m))

Si P(α₀) = 0 pour un α₀ > 0, on a un invariant d'entropie qui pourrait fermer la contraction.

## Test

```
     α      P(α)
 0.000   +0.216
 0.585   +0.039   ← exposant heuristique de Hausdorff
 1.000   +0.011
 1.200   +0.004
 1.500   −0.004   ← P(α) traverse 0 vers α ≈ 1.4
```

P(α) est strictement décroissante en α et croise 0 vers α* ≈ 1.4. On a donc un exposant critique réel.

## Verdict : ÉCHEC

(α) **P(α*) = 0 donne la *moyenne* du log-poids le long des orbites typiques, pas une borne sur chaque orbite individuelle.** Le théorème ergodique appliqué à L_{α*} donne convergence pour μ-presque-tout n où μ est la mesure invariante — exactement le résultat de Tao (itération 03).

(β) **Pour passer à "tout n", il faut un trou spectral entre λ₀ et λ₁.** Numériquement, λ₁ semble proche de λ₀ (rayon essentiel non négligeable) — ce qui interdit une contraction uniforme.

(γ) **L'opérateur L_{α*} agit sur un espace de fonctions trop gros (ℓ²(ℕ))** ; aucune borne effective sur les éléments propres "exotiques" qui pourraient encoder des orbites divergentes.

## À retenir

L'angle transfert de Ruelle est *exactement* l'angle ergodique en habillage différent. Les obstructions sont les mêmes qu'en itération 03.

## Prochaine direction

Itération 11 : approche par théorie de la complexité — l'orbite (T^k(n))_k a-t-elle une complexité de Kolmogorov sous-linéaire en k ? Si oui, cela force la périodicité (et donc l'arrêt). Spoiler : non prouvable car la borne sur K dépend de la conjecture.
