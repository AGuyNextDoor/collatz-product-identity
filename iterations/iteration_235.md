# Itération 235 — Analyse de r ≡ 7 mod 16 et r ≡ 11 mod 16

## Hypothèse

Les deux autres classes récalcitrantes (chacune 18.37 % du total) ont une structure analogue à 15 mod 16 mais moins extrême.

## r ≡ 7 (mod 16)

n = 16q + 7. T_2(n) = (48q + 22)/2 = 24q + 11. Mod 16 : 24q + 11 ≡ 8q + 11.
- q pair (q = 2s) : 24(2s)+11 = 48s+11, mod 16 = 11.
- q impair (q = 2s+1) : 48s+35, mod 16 = 3.

Donc 7 mod 16 → 11 ou 3 mod 16 selon q. 3 mod 16 est *couvert* (lemme 233.1 démontrait que r ≡ 3 mod 16 a descente certifiée en 4 étapes). 11 mod 16 est récalcitrant.

## r ≡ 11 (mod 16)

n = 16q + 11. T_2(n) = (48q + 34)/2 = 24q + 17. Mod 16 : 8q + 1.
- q pair : 16s+1 ≡ 1 mod 16. **Sort des récalcitrants** (1 mod 16 = 1 mod 8 = couvert).
- q impair : 8(2s+1)+1 = 16s+9 ≡ 9 mod 16. **Sort des récalcitrants** (9 mod 8 = 1, couvert).

Donc 11 mod 16 → 1 ou 9 mod 16 — **les deux couverts**. Cela signifie que 11 mod 16 a descente en 2 étapes !

Vérification : T_2(11) = (33+1)/2 = 17. T_2²(11) = (51+1)/2 = 26. T_2³ = 13. T_2⁴ = 20. T_2⁵ = 5. Pas une descente "rapide" sous 11... mais la descente sous **16q + 11** : on doit comparer T_2²(16q+11) = ((24q+17)·3 + 1)/2 = (72q+52)/2 = 36q + 26 si q pair. 36q+26 vs 16q+11 ⇒ 36q+26 > 16q+11 pour tout q ≥ 0. Donc T_2² n'a pas descendu. Ma "preuve" est fausse.

Reconsidérons : 11 mod 16 → 1 mod 16 (q pair) — mais ce n'est pas une descente, c'est juste la classe résiduelle.

**Erreur méthodologique** : "sortir de la classe récalcitrante" ≠ "descendre". J'avais conflé.

Le bon critère reste : T_2^j(n) < n, et cela demande de regarder les coefficients (a, b) tels que T_2^j(n) = a·q + b avec a < 16 (pour descente garantie). C'est exactement ce que fait l'algorithme `symbolic_descent` de l'iter 226.

## Leçon retenue

Mon analyse mod 16 est correcte pour **caractériser la structure du flot des classes résiduelles**, mais elle ne donne pas directement le critère de descente. Le critère de descente exige le coefficient de q (la pente sur q), pas seulement la classe résiduelle de l'output.

C'est précisément pourquoi pousser k dans le calcul symbolique reste la meilleure stratégie : à chaque itération, on suit (a, b) explicitement et on vérifie a < 2^k.

## Verdict

ÉCHEC pour cette tentative spécifique. Le mod 16 n'est pas suffisant pour caractériser la descente — il faut le calcul symbolique complet (iter 226).

Cependant, l'observation reste utile : structure mod 16 indique 11 mod 16 finit par sortir de la classe (mais peut grossir d'abord). Comparable à la phase Mersenne de 15 mod 16.
