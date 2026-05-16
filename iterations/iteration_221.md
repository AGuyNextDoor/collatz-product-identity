# Itération 221 — Représentation de Zeckendorf et hauteur Fibonacci

## Idée originale (Preece-Batenin 2025, SSRN)

Tout entier n ≥ 1 admet une unique décomposition **Zeckendorf** :
  n = F_{i_1} + F_{i_2} + ... + F_{i_k}  avec i_1 > i_2 + 1, i_2 > i_3 + 1, ... (indices non consécutifs)

où F_i sont les nombres de Fibonacci.

Définissons la **hauteur de Zeckendorf** Z(n) := i_1 (plus grand indice).

Heuristique : Z(n) ≈ log_φ(n) (φ = nombre d'or ≈ 1.618).

## Hypothèse

Construire un invariant Φ(n) := α · Z(n) + β · v_2(n) (mélange Zeckendorf height + 2-adic valuation) qui décroît strictement sous T pour un choix bien ajusté de α, β.

## Analyse

Sur n pair, T(n) = n/2 :
- v_2(T(n)) = v_2(n) − 1.
- Z(T(n)) : décomposition Zeckendorf de n/2. Pas de formule simple, car Zeckendorf n'est pas multiplicative.

Sur n impair, T(n) = 3n+1, qui est pair :
- v_2(T(n)) ≥ 1 (variable).
- Z(T(n)) : sans formule fermée non plus.

**Test conceptuel** : la décomposition Zeckendorf de 3n+1 vs n :
  Si n = F_i (cas trivial), alors 3n+1 = 3F_i+1. Or 3F_i = F_{i+1} + F_{i-2} (identité connue : 3F_n = F_{n+2} + F_{n-2}, à vérifier). Donc 3F_i + 1 = F_{i+1} + F_{i-2} + 1, et selon i, cela se réécrit. Pas une formule simple sur Z.

## Verdict : ÉCHEC (mais piste honnête)

(α) **Z n'a pas de comportement régulier sous T.** Les opérations × 3 et + 1 ne respectent pas la base Fibonacci. La décomposition Zeckendorf est définie par un algorithme glouton qui dépend de manière non-locale de tous les bits Fibonacci.

(β) **L'invariant α·Z + β·v_2 n'est pas Lyapunov.** Sur les impairs, Z(3n+1) peut augmenter de manière non bornée comparée à Z(n).

(γ) Preece-Batenin (2025, non-évalué par pairs) revendique fermer la conjecture par cet angle, mais utilise des "bornes analytiques inconditionnelles" de Krasikov-Lagarias qui sont elles-mêmes partielles. **Leur preuve dépend probablement d'une hypothèse cachée équivalente à Collatz.**

## À retenir

Zeckendorf est une **représentation de n**, pas une **structure dynamique pour T**. La représentation change de façon imprévisible sous T, donc ne donne pas d'invariant.

## Source

[Preece, Batenin 2025, SSRN 5348132](https://papers.ssrn.com/sol3/papers.cfm?abstract_id=5348132) — Integrating Zeckendorf Representation, Golden Ratio Asymptotics, and S³ Topological Constraints. Non peer-reviewed.

ÉCHEC.
