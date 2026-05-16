# Itération 231 — Structure mod 8 des résidus récalcitrants

## Hypothèse

Les résidus récalcitrants suivent une structure prévisible mod 8.

## Test

À k=24 (16 777 216 classes), 286 582 récalcitrants. Distribution mod 8 :

```
r ≡ 1 (mod 8) :     1   (0.00%)
r ≡ 3 (mod 8) : 51280   (17.89%)
r ≡ 7 (mod 8) : 235301  (82.11%)
r ≡ {0, 2, 4, 5, 6} mod 8 : 0
```

## Lemme 231.1

**Énoncé** : tout résidu récalcitrant r mod 2^k vérifie r ≡ 3 ou 7 (mod 8).

*Preuve* :
- r ≡ 0, 2, 4, 6 (mod 8) : pair. Lemme 229.1 ⇒ couvert trivialement.
- r ≡ 1 (mod 8) : alors n = 8q + 1 est impair. T_2(n) = (24q + 4)/2 = 12q + 2, pair.
  T_2(12q + 2) = 6q + 1, impair pour q quelconque. À ce stade, T_2²(n) = 6q + 1 < 8q + 1 = n
  pour q ≥ 1 (et n=1 est trivial). **Descente en 2 étapes** ⇒ r ≡ 1 mod 8 est couvert.
- r ≡ 5 (mod 8) : alors n = 8q + 5, T_2(n) = (24q + 16)/2 = 12q + 8, pair.
  T_2² = 6q + 4 < 8q + 5 pour q ≥ 0. **Descente en 2 étapes** ⇒ r ≡ 5 mod 8 couvert.
- r ≡ 3, 7 (mod 8) : descente non immédiate, c'est de là que viennent les récalcitrants. ∎

## Conséquence

Le **vrai problème** se réduit à : "tout n ≡ 3 ou 7 (mod 8) descend à 1". C'est-à-dire 1/4 de ℕ.

## Verdict : SUCCÈS PARTIEL

Le lemme 231.1 réduit Collatz à un sous-problème portant sur seulement 25 % de ℕ. Pas une preuve, mais une réduction propre.

## Sources

Connu folkloriquement (Lagarias 1985, Wirsching) ; je le redémontré formellement ici comme partie du corpus.
