# Itération 03 — Densité logarithmique (Tao 2019)

## Hypothèse

Suivre Tao (« Almost all Collatz orbits attain almost bounded values », 2019) : pour toute fonction f : ℕ → ℝ avec f(n) → +∞, on a pour la densité logarithmique 1,

  Pr[ min_{k≥0} T^k(n) < f(n) ] = 1

Si on parvient à prendre f ≡ 1 et à remplacer "densité log 1" par "tout n", on a la conjecture.

## Plan

1. Comprendre la structure de l'argument de Tao (couplage avec une marche de Markov, opérateur de transfert sur l'espace des résidus 2-adiques).
2. Identifier précisément les obstacles à f ≡ 1 et à "tout n".
3. Tester si une approche par contraction stricte (au lieu de densité log 1) est plausible numériquement.

## Test 1 — Distribution log des valeurs minimales atteintes

Résultat : pour n ∈ [2, 10⁵], m(n) = 1 pour tout n (cohérent avec la vérification de Roosendaal jusqu'à 2⁶⁸). Descente sous log₂ n :

```
n=10000  k(<log2 n)=15   k(=1)=29
n=10001  k(<log2 n)=165  k(=1)=179
n=10002  k(<log2 n)=62   k(=1)=65
```

La descente sous le seuil log₂ n se fait en O(log n) étapes typiques, puis ~log n étapes supplémentaires pour atteindre 1.

## Pourquoi l'argument de Tao ne se relève pas à "tout n"

L'argument de Tao :

1. **Réduit** la conjecture à un énoncé sur les résidus 2-adiques de n (premiers ~log log n bits).
2. **Couple** la dynamique de Syracuse à un processus de Markov sur ces résidus.
3. **Utilise** un théorème ergodique pour l'opérateur de transfert.
4. **Conclut** : pour densité logarithmique 1 des entrées, la trajectoire atteint des valeurs arbitrairement petites.

Les trois obstructions au passage à "tout n" :

(α) **Le théorème ergodique perd l'information sur les orbites exceptionnelles.** Aucune borne effective sur l'ensemble exceptionnel.

(β) **"Densité log 1" n'exclut pas un ensemble exceptionnel de cardinal infini** — par exemple les n d'une suite de croissance super-exponentielle ne pèsent rien en densité log.

(γ) **L'argument ne dit rien sur les cycles**, qui restent traités séparément (cf itération 02).

## Verdict : ÉCHEC en tant que preuve

C'est ce qui est *connu de plus avancé* en 2024. Pour le franchir, il faudrait :

- soit une **borne quantitative** sur la taille de l'ensemble exceptionnel (Tao : "I do not see an easy way to improve [the bound] much further");
- soit un **nouvel ingrédient** — pas un raffinement de l'existant.

## À retenir

- Le programme "presque tout n descend en dessous de f(n)" est saturé.
- Continuer à raffiner f est inutile : tant que la méthode est ergodique, on n'atteint pas "tout n".

## Prochaine direction

Itération 04 : changer complètement de cadre. Tenter une **fonction de Lyapunov stricte** Φ : ℕ → ℝ_{>0} telle que Φ(T(n)) < Φ(n) sur tout ℕ \ {1}. Si elle existe et est minorée par 0, n → 1 immédiatement.
