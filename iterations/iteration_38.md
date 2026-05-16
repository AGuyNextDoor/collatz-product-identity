# Itération 38 — Complexité algorithmique de σ

## Hypothèse

Si σ : ℕ → ℕ ∪ {∞} (temps d'arrêt total) est calculable comme **fonction totale** (toujours finie), alors Collatz est vraie par définition. Si σ est calculable comme **fonction partielle** (potentiellement non terminée sur des n), Collatz peut être fausse.

Donc Collatz ⇔ σ est totale ⇔ « la machine de Turing qui calcule σ termine sur toute entrée ».

## Lien avec le halting problem

Le problème de l'arrêt général est indécidable (Turing). Mais pour une machine de Turing **spécifique** (celle qui calcule σ), l'arrêt sur toute entrée est une question particulière qui peut être décidable ou non.

**Théorème de Conway (1972)** : il existe des fonctions de Collatz généralisées (Q(n) = a_i · n + b_i selon n mod k) pour lesquelles l'arrêt est **équivalent au halting problem** : indécidable.

Pour la fonction de Syracuse spécifique (k=2, a_0=1/2, a_1=3, b_0=0, b_1=1), Conway ne donne pas d'indécidabilité directe — la fonction est trop simple. Mais l'observation suggère que la conjecture pourrait être **indépendante** de PA (cf itération 13, 30).

## Analyse de complexité

Bound supérieur trivial sur σ(n) : non. La fonction σ(n) est-elle dans P, NP, EXP, ou plus haut ?

- Calculer σ(n) demande de simuler T jusqu'à 1.
- Le pire cas connu : σ(27) = 111, σ(27114424) = 136 — petits.
- Empiriquement σ(n) = O(log² n).

Si σ(n) = O(log^c n), alors σ est dans P. La fonction est très probablement dans P.

Mais "σ est dans P" ne dit pas "σ est totale". σ pourrait être non totale et calculable par une machine en P partout où elle est définie.

## Verdict : ÉCHEC

La théorie de la complexité ne distingue pas "totale" de "presque totale". Aucun théorème de complexité ne ferme Collatz.

## Prochaine direction

Itération 39 : retour aux fondations — réessayer **la fonction de Lyapunov non locale** (pas paramétrique simple comme iter 04, mais via une intégrale sur l'orbite).