# Itération 377 — Réduction à mixing one-bit (arXiv 2603.25753, 2026)

## Le résultat révolutionnaire

Le papier **réduit Collatz à une question d'équirépartition d'un seul bit** :

> **Question** : Toute orbite Collatz visite-t-elle les résidus 9 (mod 32) et 25 (mod 32)
> avec fréquences approximativement égales, le long des burst-ending times,
> dans la classe dominante n ≡ 1 (mod 8) ?

C'est **extrêmement spécifique** et **équivalent à Collatz** (après leur réduction).

## Théorème 4.2 (Map Balance Theorem) — DÉMONTRÉ

> Parmi les "gap-producing burst residues modulo 2^K", les comptes mappant vers résidus
> ≡ 3 (mod 8) vs ≡ 7 (mod 8) **diffèrent d'exactement ±1** pour tout K ≥ 5.

Donc T elle-même ne biaise pas — c'est seulement la dynamique des orbites qui doit être équilibrée.

## L'unique pas ouvert (Section 5.9)

> Montrer que le mixing surplus **M_9(T) − M_25(T)** domine le terme non-mixing.

**Évidence numérique** ✓. **Preuve déterministe** : ouverte.

## Pourquoi c'est important pour ma boucle

Cette réduction transforme **les 3 lacunes de iter 101** en **1 énoncé combinatoire précis**. C'est un raffinement notable.

Comparaison avec ma boucle :
- Iter 231 : récalcitrants ⊂ {3, 7} mod 8 → Collatz réduit à 25 % de ℕ.
- Iter 233 : récalcitrants ⊂ {7, 11, 15} mod 16 → Collatz réduit à 18.75 %.
- **arXiv 2603.25753** : Collatz ⇔ équilibre 9 vs 25 mod 32 dans une sous-classe.

Cette réduction est plus profonde que la mienne car elle ne suppose pas l'arbitrarité de l'angle d'attaque ; elle distille la question à **un seul bit de différence**.

## Mon idée originale 5 : tester l'équilibre 9 vs 25 mod 32 numériquement

Si on peut empiriquement vérifier sur un très grand échantillon que M_9(T) − M_25(T) est borné inférieurement par un δ > 0, alors le pas reste à faire en preuve déterministe.

Mais essayons aussi : peut-on **prouver** ce bit-bias par un argument 2-adique ? La conjugaison Q de Lagarias (iter 06) envoie ℕ vers ℤ_2 avec une mesure naturelle (Haar). Sous Haar, les résidus 9 mod 32 et 25 mod 32 ont chacun mesure 1/32. Par ergodicité (Roif iter 376), Haar-presque-toute orbite visite ces deux résidus avec fréquence 1/32 chacune.

**Donc Haar-presque-toute orbite a M_9 = M_25 asymptotiquement.**

Le problème : Haar-presque-tout ≠ tout n. Encore iter 101 lacune 1.

## Verdict

Belle réduction, mais ramène à la même lacune fondamentale.

ÉCHEC mais raffinement structurel.

Source : [arXiv 2603.25753 (mars 2026)](https://arxiv.org/abs/2603.25753).
