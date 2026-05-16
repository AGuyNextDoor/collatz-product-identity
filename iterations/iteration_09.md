# Itération 09 — Opérateur de Markov sur résidus mod 2^k · 3^l

## Hypothèse

Construire la matrice de transition P sur l'espace fini Z/(2^k · 3^l)Z induite par T. Si le rayon spectral ρ(P) < 1 dans une norme appropriée (pondérée par la taille), la dynamique contracte uniformément.

## Construction

État : résidu r mod M, M = 2^k · 3^l.
Transition : T agit sur les résidus de manière déterministe (pas stochastique), mais on peut pondérer par 1/2 ou 1 selon l'étape.

Formellement, considère l'opérateur sur ℓ²(ℕ) : (Lf)(n) = f(T(n)) · w(n), où w(n) compense la non-stochasticité.

## Test

Pour différentes profondeurs, calcul du rayon spectral :

```
k=3 l=2 M=  72  rho(P) = 1.000000
k=4 l=3 M= 432  rho(P) = 1.000000
k=5 l=3 M= 864  rho(P) = 1.000000
k=6 l=3 M=1728  rho(P) = 1.000000
```

## Verdict : ÉCHEC (raison structurelle)

P est une matrice de **permutation déterministe** (chaque résidu a exactement un successeur), donc unitaire, donc ρ(P) = 1 toujours. Aucune contraction spectrale n'est possible sur l'espace des résidus seuls.

Pour avoir contraction, il faut introduire un poids dépendant de la taille de l'élément représenté — ce qui ramène exactement au drift logarithmique de l'itération 01 et hérite de ses obstructions.

## À retenir

L'analyse spectrale "naïve" sur résidus ne distingue pas la dynamique de Syracuse de n'importe quelle bijection. Toute la difficulté est dans le poids de taille, qui est non spectral.

## Prochaine direction

Itération 10 : opérateur de transfert pondéré (Ruelle–Perron–Frobenius). Plutôt qu'une matrice sur résidus, opérateur sur fonctions f : ℕ → ℝ avec (Lf)(n) = Σ_{T(m)=n} (1/|T'(m)|) f(m). Spectre = source d'information dynamique.
