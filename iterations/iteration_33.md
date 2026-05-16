# Itération 33 — Machine à états finis : co-évolution mod 2 et mod 3

## Idée

Étudier l'évolution conjointe (n mod 2, n mod 3) sous T. Cela donne une machine à 6 états.

## Construction

État (a, b) avec a = n mod 2 ∈ {0, 1}, b = n mod 3 ∈ {0, 1, 2}.

Transitions sous T (cas a=0 : T(n) = n/2, cas a=1 : T(n) = 3n+1) :

| n mod 6 | a | b | T(n) mod 6 | a' | b' |
|---------|---|---|------------|----|----|
| 0 | 0 | 0 | (0/2) → mod 3 dépend | ? | ? |

Détail. n = 6k+r pour r = 0..5.

- r=0 : n=6k, T(n)=3k, T(n) mod 6 = 3k mod 6. Si k pair, T(n) ≡ 0 ; si k impair, T(n) ≡ 3. Cela dépend de k, pas seulement de r.

**Problème** : T(n) mod 6 n'est pas une fonction de n mod 6 seul. Il faut plus d'information (n mod 12 par exemple).

Calcul pour n mod 12 :
- n = 12k : T = 6k, T mod 12 dépend de k mod 2.

Donc l'état (n mod 2^a · 3^b) n'est jamais auto-suffisant pour calculer T mod (même module). On a besoin de bits supplémentaires.

## Conséquence : Markov chain sur ℤ_2 × ℤ_3 (complétés)

Sur le complété 2-adique × 3-adique, T agit. Cette construction est exactement la conjugaison de Lagarias (itération 06) en double, mais en pratique l'action sur ℤ_3 est triviale (T n'utilise pas la structure 3-adique fine).

**Aucune information nouvelle.** Mod 3 n'apporte pas de "deuxième dimension" parce que T n'a pas d'invariant 3-adique.

## Verdict : ÉCHEC

La co-évolution mod 2·mod 3 ne fournit pas de FSM exploitable. C'était une piste raisonnable a priori, mais l'asymétrie 2/3 de T la rend stérile.

## Prochaine direction

Itération 34 : approche "**géométrie hyperbolique**" — voir l'arbre des préimages comme un arbre de Bass-Serre et chercher une isométrie / une représentation dans SL(2, ℝ) qui linéarise T.