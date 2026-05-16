# Itération 335 — Résultat k=31

```
k=31 : prouvé 2 123 841 569 / 2 147 483 648 = 98.8991 %
temps : 1887.1s (31 minutes, 16 cores M4 Max)
récalcitrants : 23 642 079
```

## Trend complet

```
k=14 : 95.5127 %
k=18 : 97.1405 %
k=22 : 97.7774 %
k=26 : 98.4542 %
k=28 : 98.6870 %
k=30 : 98.8106 %
k=31 : 98.8991 %  (+0.0885 %)
```

## Lemme 335.1 (nouveau)

Pour tout n ∈ ℕ avec n ≥ 2 :
  (a) n ≤ 2^68 (Roosendaal), ou
  (b) (n mod 2^31) ∈ R_31 (2 123 841 569 résidus certifiés explicitement),
⇒ Collatz vraie pour n.

Couverture asymptotique : **98.8991 %** de ℕ.

ÉCHEC pour Collatz globale.
