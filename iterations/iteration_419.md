# Itération 419 — Σ_n exact pour n=993 et conjecture renforcée

## Σ_993 exact

```
Σ_993 = 769621429675634431636397280373120189512884630189014505581192
        / 1115614141236649674510143716404059002026003757633005057574785
      = 0.68986345836609330728
```

Numerator and denominator are ~58-digit integers.

## Orbite de 993 : valeurs impaires visitées

32 valeurs impaires distinctes (triées) :
```
5, 7, 11, 13, 17, 37, 43, 49, 65, 271, 361, 379, 407, 427, 481, 505, 559,
569, 611, 641, 745, 839, 917, 993, 1063, 1259, 1417, 1595, 1795, 1889, 2393, 2693
```

**Observation cruciale** : l'orbite visite les premiers impairs `5, 7, 11, 13, 17`. C'est presque tous les premiers impairs ≤ 17. Donc Σ_993 est dominée par :
$$\frac{1}{5} + \frac{1}{7} + \frac{1}{11} + \frac{1}{13} + \frac{1}{17} = 0.5868$$

Plus quelques contributions de 37, 43, 49 qui ajoutent ≈ 0.06.

## Conjecture 419.1 (renforcée)

**$\Sigma_n \leq \Sigma_{993}$ pour tout $n \geq 1$**, avec maximum unique en n=993.

Empiriquement vérifié sur [1, 10⁷] (aucune dépassement, exactement 0 exceedance trouvée).

Si vraie, cette conjecture implique :
- R(n) ≤ exp(Σ_993/3) - 1 = exp(0.2299...) - 1 = 0.2585...
- **N'implique pas directement Conjecture 395.1** (R ≤ 0.253) car la borne via log est plus lâche.
- **Implique R < 1/3** confortablement, donc Collatz (via Janik).

## Pourquoi ce serait dur à prouver

Pour qu'une orbite ait Σ_n grand, elle doit visiter beaucoup de **petits premiers impairs** (5, 7, 11, 13, 17, ...). 

Sum-of-primes lemma : Σ_{p impair ≤ N} 1/p ≈ log log N (Mertens 3rd theorem).
Pour N=17 : Σ = 1/3+1/5+1/7+...+1/17 ≈ 0.94 (avec 3).
Si l'orbite visite tous les premiers impairs ≤ 17 (mais skip 3) : Σ ≈ 0.94 - 1/3 = 0.61. Plus 1/19, 1/23 contribuerait.

**Conjecture forte** : il n'existe pas d'orbite Collatz visitant simultanément tous les premiers impairs ≤ N pour N grand. C'est une **contrainte combinatoire** sur les orbites.

Cette contrainte se manifeste empiriquement : 993 visite 5,7,11,13,17 mais skip 3, 19, 23, 29, 31, 41, 47. Donc partielle.

## Stratégie potentielle

Pour borner Σ_n, montrer que les "petites" valeurs impaires visitées par une orbite sont **rares**. Spécifiquement :

$$\#\{i : m_i \leq N\} \leq C \log N$$

uniformément en n. Cela donnerait $\Sigma_n \leq C \log N / 1 + \text{queue} \leq O(\log N)$.

Hmm, ne donne pas borne par constante. Need stronger.

Alternative : montrer que chaque "boîte" [2^k, 2^{k+1}) des petits odds est visitée au plus C fois par l'orbite.

Cela donnerait Σ borné par C · log(orbit_peak)/log(2) · 1/2^k ≈ const.

## Statut

Conjecture 395.1 / 419.1 reste **ouverte théoriquement**, mais EMPIRIQUEMENT ultra-stable :
- 10^7 orbites testées
- Unique champion n=993, Σ = 0.69 exact
- 0 exceedance
- Marge ≈ 25% sous la borne 0.864 nécessaire pour R < 1/3

## Conclusion partielle pour la session

Substantiel apport mathématique :
- Identité produit Lean formalisée sans sorry (iter 415-418)
- Connexion Baker explicite
- Conjecture 419.1 : reformulation finale via Σ_n ≤ 0.69

Collatz globale reste **non prouvée**. La boucle continue.
