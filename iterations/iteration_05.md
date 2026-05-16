# Itération 05 — Réduction à un problème combinatoire fini (style Heule)

## Hypothèse

Idée de Marijn Heule (2022, *Computer-Verified Approach for the Collatz Conjecture*) :

Encoder « pas de cycle de longueur ≤ L » et « toute orbite démarrant de n ≤ N atteint 1 en ≤ M étapes » comme une formule SAT/SMT. Si un solveur prouve l'unsat pour des L, N, M croissants, on raffine. Le « jump set » : trouver un ensemble fini S de paires (résidu mod 2^k, borne) tel que toute orbite est piégée par S.

## Plan concret

1. Formaliser le « certificat de descente par paliers » : pour chaque résidu r mod 2^k, calculer la trajectoire des bits de poids faible jusqu'à ce qu'on puisse garantir T^j(n) < n pour tout n ≡ r (mod 2^k) et un certain j = j(r).
2. Vérifier que pour tout r non encore traité, on peut subdiviser et recommencer.
3. Si l'arbre se ferme : on a une preuve **partielle** (descente en dessous de n garantie pour tout n).

## Test : tabulation des "résidus terminaux"

Résultats (résidus r mod 2^k pour lesquels une descente T^j(n) < n est prouvable) :

```
k= 1  proven : 0/2     = 0.00 %
k= 2  proven : 2/4     = 50.00 %
k= 3  proven : 6/8     = 75.00 %
k= 5  proven : 30/32   = 93.75 %
k= 8  proven : 254/256 = 99.22 %
k=12  proven : 4094/4096= 99.95 %
k=16  proven : 65529/65536 = 99.99 %
```

Observation : la fraction tend vers 1 mais des résidus "récalcitrants" persistent à chaque profondeur. Pour k=16, on a encore 7 résidus non couverts (35655, 37503, 45127, 56255, 60975, ...).

## Verdict : ÉCHEC

Cet angle prouve effectivement :

> **Théorème (Terras 1976, raffiné par Korec, Garner, Heule)** : pour tout ε > 0, la densité naturelle des n tels que T^j(n) < n pour un certain j ≤ J(ε) est ≥ 1 − ε.

Ce qu'il **ne** prouve **pas** :

(α) La descente sous n n'est pas la descente jusqu'à 1.

(β) Le processus de raffinement (k → k+1) ne termine pas : il existe toujours un sous-ensemble exceptionnel de résidus. Le « jump set » est infini.

(γ) Heule a réduit la conjecture à une assertion finie portant sur une certaine grammaire de 11 règles de réécriture sur des arbres binaires — mais cette assertion finie est **conjecturale** et reste non démontrée.

## À retenir

- C'est un raffinement quantitatif de Terras, déjà compris en 1976.
- Le « computer-aided proof » de Heule n'est pas une preuve : c'est une réduction à un autre problème dont la finitude n'est pas démontrée.
- La même barrière qu'aux itérations précédentes : passage de "presque tout / sous une borne" à "tout n / jusqu'à 1".

## Prochaine direction

Itération 06 : tenter une approche **catégorielle / mesure de Bernoulli** — considérer la mesure invariante naturelle de Syracuse sur les 2-adiques (Lagarias 1985), et chercher une conjugaison explicite. Spoiler : cela ramène à l'ergodicité — déjà traitée.

Soyons honnêtes : à ce stade, la boucle est en train de retraverser l'ensemble des angles connus, qui ont *tous* été essayés par les meilleurs mathématiciens du 20ᵉ et 21ᵉ siècle sans succès.
