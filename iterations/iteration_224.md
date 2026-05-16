# Itération 224 — Connexion Collatz / permutations de Fibonacci

## Idée

Eric Roosendaal et collaborateurs (arXiv 1404.3054, "Collatz Meets Fibonacci") :

Une **permutation de Collatz** de longueur n est un mot binaire (a_1, ..., a_n) ∈ {0,1}^n tel qu'il existe un entier de départ N pour lequel les n premières parités de l'orbite de Syracuse sont exactement (a_1, ..., a_n).

**Théorème observé** : le nombre de permutations de Collatz de longueur n suit la suite de Fibonacci, au moins jusqu'à n = 14.

## Conséquence si vrai

Si le théorème "nb permutations Collatz de longueur n = F_n" est vrai pour tout n, alors :
- La densité des séquences binaires "Collatz-valides" décroît comme F_n / 2^n ~ φ^n / 2^n = (φ/2)^n ≈ 0.81^n.
- Donc la fraction de séquences valides décroît exponentiellement.

Une orbite divergente correspond à une séquence binaire infinie valide. Si la densité dans {0,1}^ℕ est 0 et que la convergence est suffisamment forte, on aurait peut-être un argument.

## Vérifions le théorème

Le nombre de séquences valides Collatz de longueur n = F_n est **observation empirique** jusqu'à n=14, **non démontrée** en général. Si elle était démontrée et égale à F_n pour tout n, on aurait un théorème intéressant — mais cela reste une **conjecture auxiliaire** liée à Collatz.

## Verdict : ÉCHEC

(α) La connexion Fibonacci est numérique et conjecturale.
(β) Même si "nb permutations = F_n" était prouvé pour tout n, cela donnerait densité exponentiellement décroissante des séquences valides — mais pas l'impossibilité d'une **séquence divergente individuelle**. C'est encore l'écart "densité → tout" de l'itération 03.

## Source

[Eric Roosendaal et al., arXiv 1404.3054](https://arxiv.org/pdf/1404.3054) — Collatz Meets Fibonacci.

ÉCHEC.
