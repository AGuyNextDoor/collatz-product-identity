# Itération 01 — Drift logarithmique moyen

## Hypothèse

Sur l'application comprimée T₂ : n impair ↦ (3n+1)/2 ; n pair ↦ n/2, si les parités successives se comportent comme un tirage de Bernoulli(1/2) indépendant, l'espérance de log₂(T₂(n)) − log₂(n) vaut :

  E[Δ] = ½·log₂(3/2) + ½·log₂(1/2) = ½·log₂(3/4) ≈ −0.2075

Comme E[Δ] < 0, par loi des grands nombres, log₂(n) tend vers −∞, donc n atteint 1.

## Test

Vérification numérique de la fréquence empirique d'impairs et de la moyenne du log-pas sur les orbites jusqu'à 1 pour n = 1..10⁵.

```
N = 100000
frac(impair) empirique sur orbites    = 0.49589  (attendu ~0.5)
E[Δ log2] empirique par étape         = -0.21098  (heuristique ~ -0.2075)
```

## Verdict : ÉCHEC en tant que preuve

Les chiffres confirment **exactement** le calcul heuristique, mais cela n'est **pas** une preuve. Trois trous logiques irréductibles :

1. **L'indépendance n'est pas démontrée.** Que les parités successives se comportent statistiquement comme Bernoulli(1/2) i.i.d. est une *observation empirique*, pas un théorème. Sur une orbite donnée, les parités sont déterministes ; elles sont fonction de n.
2. **Une espérance négative n'exclut pas une trajectoire divergente individuelle.** La marche aléatoire simple a E[Δ]=0 et reviens p.s. à 0, mais une marche avec drift négatif et variance positive peut quand même partir à +∞ avec proba > 0 si elle n'est pas bornée par construction. Ici on a un drift négatif strict, ce qui par Borel-Cantelli/LGN entraîne que **dans le modèle probabiliste** presque-sûrement n→1. Mais Syracuse n'est pas un tirage : c'est une seule trajectoire par n.
3. **Le passage du modèle probabiliste au modèle déterministe est le cœur du problème.** Tao 2019 a fait l'essentiel du chemin probabiliste (densité logarithmique 1 atteint en dessous d'une fonction qui tend vers 0). Mais "presque tout n" n'est pas "tout n", et le passage requiert d'écarter les éventuels cycles non triviaux et les éventuelles orbites divergentes — ce qu'aucun argument heuristique ne fait.

## À retenir

- L'heuristique 3n/4 est correcte numériquement mais ne fait que **reformuler** la conjecture en termes probabilistes.
- Le problème véritable se scinde en deux sous-problèmes :
  - **(C)** Pas de cycle non trivial.
  - **(D)** Pas d'orbite divergente vers +∞.
- Tao a partiellement réglé (D) en mesure. (C) reste très ouvert.

## Prochaine direction

Itération 02 : attaquer (C) — montrer qu'il n'existe pas de cycle non trivial. Stratégie standard : minoration sur l'écart entre puissances de 2 et puissances de 3 (théorie des formes linéaires de logarithmes, Baker).
