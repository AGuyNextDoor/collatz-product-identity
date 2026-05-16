# Itération 32 — Marche aléatoire sur graphe pondéré (Polya)

## Idée

**Théorème de Polya** : une marche aléatoire simple sur ℤ^d est récurrente ssi d ≤ 2.

Analogie : si on peut modéliser l'orbite de Syracuse comme une marche aléatoire dans un espace de dimension effective ≤ 2, on obtient récurrence — donc retour à 1.

## Construction

Sur ℝ, prenons X_n = log T^n(n). Le pas est :
  X_{n+1} − X_n = −log 2 (proba ~ 1/2) ou +log(3/2) (proba ~ 1/2 ; on prend T₂ comprimé).

C'est une marche aléatoire 1D avec :
- pas négatif : −log 2 ≈ −0.693, proba 1/2
- pas positif : log 3 − log 2 ≈ +0.405, proba 1/2

Drift : E[X_{n+1} − X_n] = (1/2)(−log 2 + log 3 − log 2) = (1/2)(log 3 − 2 log 2) = (1/2) log(3/4) ≈ −0.144 < 0.

Variance par pas : Var = (1/2)(log 2)² + (1/2)(log 3 − log 2)² − ((1/2)log(3/4))² ≈ 0.282.

## Polya appliqué

Sur ℝ avec drift strictement négatif, la marche **diverge vers −∞** presque sûrement (LGN). Donc X_n → −∞, donc T^n(n) → 0... mais c'est dans ℕ, donc T^n(n) atteint 1.

**Mais** : ce n'est qu'une marche aléatoire heuristique — les pas réels sont déterministes, pas tirés selon Bernoulli(1/2). La preuve par Polya/LGN ne s'applique pas littéralement à Syracuse.

## Le verrou (encore le même)

Pour passer de "marche aléatoire avec drift négatif" à "trajectoire déterministe de T", il faut **prouver l'équidistribution des parités sur l'orbite individuelle**, exactement ce qu'on ne sait pas faire.

D'après Tao (itération 03) : pour Haar-presque-tout x ∈ ℤ_2 (mesure 2-adique), la séquence de parités est équidistribuée. Mais "presque-tout" en mesure 2-adique ≠ "tout entier positif".

## Verdict : ÉCHEC

Polya marche pour la **marche aléatoire**, pas pour Syracuse déterministe. C'est encore une fois l'écart "presque tout" → "tout" qui bloque.

## Bilan après 32 itérations

32 angles. Chaque tentative échoue par la même barrière déjà identifiée. Aucune percée.

## Prochaine direction

Itération 33 : tentative d'une approche **algorithmique constructive** — construire la preuve incrémentalement par règles de réécriture certifiées. Si toutes les classes mod 2^k sont traitées par une descente bornée, on s'approche d'une preuve.

(Note : c'est l'approche de Heule de l'iter 05, mais formalisée en système de réécriture)