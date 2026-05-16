# Itération 02 — Élimination des cycles via 2^E vs 3^k

## Hypothèse

Tout cycle non trivial impose une équation diophantienne entre puissances de 2 et de 3 qui, par Baker (formes linéaires en logarithmes), est impossible.

## Mise en place

Soit C un cycle non trivial. Notons a₁, …, a_k les **valeurs impaires** rencontrées, dans l'ordre. Entre deux impairs consécutifs, 3a_i + 1 = 2^{e_i} · a_{i+1} avec e_i ≥ 1. Notons E = e₁ + … + e_k (nombre total de divisions par 2 dans le cycle).

Par récurrence sur le cycle :
  a₁ · 2^E = 3^k · a₁ + R    avec R := ∑_{i=1..k} 3^{k-i} · 2^{e_{i+1}+…+e_k}

donc

  (2^E − 3^k) · a₁ = R  > 0.

Conséquences immédiates :

(i)  2^E > 3^k,  donc E/k > log₂ 3 ≈ 1.5849625…
(ii) a₁ = R / (2^E − 3^k).

Pour qu'un cycle de "petites valeurs" existe, il faut 2^E − 3^k **petit** comparé à R, donc 2^E/3^k **proche de 1**.

## Test numérique

Convergents de log₂ 3 et |2^E − 3^k| :

```
     E     k            E/k   log10|2^E-3^k|    log10(min(2^E,3^k))
     8     5   1.6000000000            1.114                  2.386
    19    12   1.5833333333            3.854                  5.720
    65    41   1.5853658537           17.624                 19.562
    84    53   1.5849056604           22.607                 25.287
   485   306   1.5849673203          143.009                145.999
 24727 15601   1.5849625024         7438.829               7443.569
```

L'écart log10|2^E−3^k| / log10(min(2^E,3^k)) tend vers 1 par en dessous — autrement dit le ratio |2^E−3^k|/2^E peut devenir aussi petit que ~max(E,k)^(−c) (Rhin 1987, c ≈ 13.3), mais pas plus.

## Calcul de la borne sur a_min

De (2^E − 3^k) · a₁ = R avec R ≤ k · 3^(k−1) · 2^max(e_i) (majoration grossière, voir Eliahou 1993 pour l'estimation fine) et |2^E − 3^k| ≥ 2^E · C · max(E,k)^(−13.3) (Rhin) :

  a_min ≥ max(E,k)^c / (poly k)

Eliahou (1993) puis Simons–de Weger (2005) ont raffiné ce calcul et obtenu : tout cycle non trivial a longueur k ≥ ~1.7·10⁹ et `a_min` ≥ 2·10²⁰.

Comme la vérification numérique va jusqu'à ~2⁶⁸ ≈ 3·10²⁰, **les cycles non triviaux sont presque exclus**, mais pas formellement.

## Verdict : ÉCHEC en tant que preuve

Cette approche par Baker/Rhin **n'exclut pas** les cycles arbitrairement longs. Plus précisément :

1. Rhin donne une borne effective sur |E·log 2 − k·log 3|, mais l'exposant 13.3 est trop faible : il croît en (max E,k)^(−13.3), pas exponentiellement.
2. La conjecture de Lang sur les formes linéaires en logarithmes (non démontrée) donnerait une borne exponentielle qui exclurait tous les cycles — mais elle est elle-même ouverte.
3. Donc cette voie ramène la conjecture de Syracuse (pour la partie cycles) à un autre problème ouvert d'égale difficulté.

## À retenir

- Cette ligne traite uniquement (C), pas (D).
- Elle réduit (C) à un problème de théorie des nombres transcendantes effective, lui-même ouvert.
- Aucune nouvelle borne accessible sans avancée majeure en théorie de Baker.

## Prochaine direction

Itération 03 : attaquer (D) — orbites divergentes — par l'argument de densité logarithmique de Tao (2019), et voir si on peut faire passer "presque tout" à "tout".
