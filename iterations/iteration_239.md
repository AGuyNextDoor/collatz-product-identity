# Itération 239 — Limite intrinsèque de l'algorithme : k étapes max

## Test

```
  k    plus petit n récalcitrant   σ(n)    max orbite
  8                            27    111         9232
 10                            27    111         9232
 12                            27    111         9232
 14                            27    111         9232
 18                            27    111         9232
 20                            27    111         9232
```

Le plus petit récalcitrant est **27 à toute profondeur k testée**.

## Analyse mathématique

L'algorithme `symbolic_descent` suit (a, b) tel que T_2^j(n) = a·q + b avec n = q·2^k + r.

Initialement a = 2^k. À chaque étape T_2 :
- pas pair : a → a/2.
- pas impair : a → 3a/2.

Donc après j étapes, a = 2^k · 3^J / 2^j où J = nb pas impairs.

**Pour que a reste entier**, il faut 2^j | 2^k · 3^J, donc j ≤ k.

**Au pas j = k+1**, a devient fractionnaire, et l'algorithme break.

## Conséquence : limite intrinsèque

L'algorithme certifie uniquement les résidus dont **descent sous r se produit en ≤ k étapes T_2**.

Pour r=27, le plus petit j avec T_2^j(27) < 27 est ~60 (l'orbite de 27 monte d'abord à 9232 puis descend). Donc r=27 exige **k ≥ 60** pour être certifié.

À k=60, il y a 2^60 ≈ 10^18 résidus, infaisable même sur M4 Max.

## Lemme 239.1 (limite de la méthode)

**Énoncé** : `symbolic_descent` certifie un résidu r mod 2^k ⇔ ∃ j ≤ k tel que pour tout q ≥ q_min, T_2^j(q·2^k + r) < q·2^k + r.

**Corollaire** : si min{j : T_2^j(r) < r} > k pour un r donné, alors r reste récalcitrant à profondeur k.

## Conséquence pour Collatz

Les récalcitrants à grand k sont les n dont l'orbite **monte beaucoup avant de descendre**. Les orbites Mersenne 2^k − 1 (cf lemme 234.1) sont les pires : montent à 3^k − 1 ≈ n^{log_2 3} avant descente.

Pour qu'un n soit certifié par cette méthode, il faut k ≥ argmin_j {T_2^j(n) < n}. Pour n = 2^m − 1, cet argmin ≈ m, donc on a besoin k ≥ m, donc 2^k ≥ 2^m. C'est compatible avec n < 2^k mais juste.

**En fait** : la méthode peut prouver descente pour tous les n avec orbite "moins haute" que k. Mais elle ne peut **jamais** prouver descente pour TOUS les n simultanément, car il existe toujours des Mersenne plus grands.

## Verdict

**Limite explicite** : la méthode symbolic_descent atteint au mieux la couverture "tout n ≤ 2^k avec orbite max ≤ 2^k". C'est en gros la conjecture vérifiée jusqu'à 2^k, plus l'extension à des récidives au-delà via le certificat de classe résiduelle.

Cela explique pourquoi pousser k au-delà de 30 demande des ressources exponentielles pour un gain marginal : la fraction des n avec orbite max > 2^k décroît mais reste positive à tout k fini.

## Cumul corpus (13 lemmes)

```
226.1, 227.1, 229.1, 229.2, 230.1, 231.1, 232.1, 233.1, 234.1, 236.1, 237.1, 238.1, 239.1
```

Lemme 239.1 documente la limite intrinsèque de l'approche actuelle.
