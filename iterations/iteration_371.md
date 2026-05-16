# Itération 371 — IDÉE ORIGINALE : encodage en mot non-commutatif sous une norme algébrique

## Hypothèse

Soit M le monoïde libre {x, y}* où x="÷2" (pair) et y="(3·+1)/2" (impair). Chaque n ∈ ℕ correspond à un mot unique w(n) ∈ M (le mot des parités, cf iter 26).

**Nouvelle idée** : définir une **norme algébrique** ‖·‖ : ℝ[M] → ℝ_{≥0} sur l'algèbre du monoïde, telle que :
- ‖w(n)‖ croît "linéairement" avec longueur de l'orbite ;
- ‖concaténation‖ est sous-multiplicative ;
- Collatz devient : pour tout n, w(n) est de longueur finie ⇔ ‖w(n)‖ < ∞.

## Construction concrète

Posons ‖x‖ = 1/2, ‖y‖ = 3/2 et étendons sous-multiplicativement : ‖x_{i_1} x_{i_2} ... x_{i_k}‖ = ∏ ‖x_{i_j}‖.

Pour w = x^E y^J (mots commutatifs) :
  ‖w‖ = (1/2)^E (3/2)^J = 3^J / 2^{E+J}

Pour qu'orbite de n soit "bornée" il faut ‖w(n)‖ → 0 ou borné. Or à orbite finie, ‖w(n)‖ = (rapport final/initial) = 1/n. Donc ‖w(n)‖ = 1/n et tend bien vers 0 (puisque n est fixé).

Pour orbite divergente, w(n) infinie, et on doit prendre la limite. Si T^k(n) → ∞, alors ‖w(n)(k)‖ = T^k(n)/n → ∞. Donc ‖·‖ DIVERGE.

## Reformulation

**Collatz ⇔ pour tout n, ‖w(n)‖ → 0** sous l'évaluation w → T^|w|(n)/n.

Mais ‖·‖ tel que je l'ai défini est juste une encodage de la dynamique. La condition de convergence est tautologique.

## Tentative de norme non triviale

Soit ‖x‖ = ‖y‖ = 1 (uniforme). Alors ‖w‖ = longueur(w). Collatz ⇔ longueur(w(n)) finie pour tout n. Encore tautologique.

Cherchons ‖·‖ telle que :
  (a) ‖xy‖ < ‖x‖ · ‖y‖ ou ‖xy‖ < 1 (contraction)
  (b) longueur(w(n)) borne sur le poids ‖·‖

Cela exige sous-multiplicativité stricte. Tentons ‖x‖ = a, ‖y‖ = b avec ab < 1, en notant que la combinaison xy correspond à "pair puis impair" = pair·(3·+1)/2.

‖xy‖ = ab. Pour qu'une orbite typique avec ratio E/J ≈ log_2 3 contracte :
  (1/a)^E · (1/b)^J = 1/n
  E log(1/a) + J log(1/b) = log n
  
Et on veut convergence ssi 1/n → 0 ssi n → ∞... attendons, on veut Collatz, donc n → 1, ce qui est ‖w‖ → 1/(initial).

## Bilan

L'algèbre de monoïde n'apporte pas d'information additionnelle. Toute norme est *forcément* équivalente à la condition n → 1 puisque w(n) code exactement la dynamique.

ÉCHEC. Idée originale 2.

## Conclusion

Mes deux idées originales (370 et 371) confirment le résultat de l'iter 04, 07, 17 : **aucune structure algébrique linéaire ne capture la dynamique de T**. Le théorème de Conway sur l'indécidabilité des Collatz généralisés est cohérent avec cette obstruction.

Pour une vraie idée nouvelle, il faudrait sortir entièrement du cadre linéaire/algébrique. Itération 372 va tenter une approche **topologique inattendue**.
