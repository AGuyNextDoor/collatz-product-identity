# Itération 30 — Hypothèse : Collatz comme énoncé "à la Goodstein"

## Idée originale

**Théorème de Goodstein** (1944) : toute suite de Goodstein termine en 0. La preuve passe par les **ordinaux** < ε₀ : on associe à chaque terme un ordinal qui décroît strictement, et la décroissance dans les ordinaux force la terminaison.

**Conjecture exploratoire** : la conjecture de Syracuse est de même nature — il existe une fonction Φ : ℕ → On (ordinaux) telle que Φ(T(n)) < Φ(n) dans l'ordre des ordinaux, et donc T^k(n) atteint un cas de base (= 1).

## Construction tentée

Pour Goodstein, l'ordinal associé à m est obtenu en réécrivant m en notation héréditaire base b puis en remplaçant b par ω. La décroissance vient de la suppression de 1 final, qui correspond à une décroissance ordinale.

Tentative analogue pour Syracuse : pour n, écrire en base 2 hérité, remplacer 2 par ω, obtenir un ordinal Φ(n). Vérifier Φ(T(n)) < Φ(n) ?

n = 4 = 2² → Φ(4) = ω²
T(4) = 2 → Φ(2) = ω
ω < ω² ✓

n = 3 = 2+1 → Φ(3) = ω+1
T(3) = 10 = 2³+2 → Φ(10) = ω³+ω
ω+1 < ω³+ω ? Oui (ω³+ω > ω³ > ω·ω > ω+1).
**Mais on veut Φ(T(n)) < Φ(n)**, i.e. ω³+ω < ω+1. FAUX.

Donc l'ordinal Φ(n) = écriture héréditaire base 2 ne décroît PAS sous T. Échec immédiat.

## Approche affinée

Cherchons une fonction g : ℕ → On qui décroît effectivement. On a besoin :
- g(2n) = quelque chose < g(n) si n > 1 (croissance modérée sur pairs)... attendons, T(2n) = n, donc on veut g(n) < g(2n). C'est-à-dire g doit *croître* sur les pairs.
- g(2n+1) > g(6n+4) : décroissance sur impairs.

Si g(n) = log n (cas réel ordinal), alors g(2n+1) ≈ log(2n+1), g(6n+4) ≈ log(6n+4) = log(2n+1) + log(3) (approx), donc g(6n+4) > g(2n+1). FAUX SENS.

Donc aucune fonction simple ne décroît systématiquement. C'est exactement l'obstacle Lyapunov (itération 04) en habillage ordinal.

## Lien avec l'indépendance de PA

Goodstein est démontré dans ZFC mais **indépendant de PA** (Kirby–Paris 1982). Si Collatz est de même nature et nécessite des ordinaux > ε₀, il pourrait être indépendant de PA.

C'est une vraie conjecture méta-mathématique : **Collatz pourrait être indépendant de PA**. Aucune preuve d'indépendance n'est connue, mais Conway a un résultat dans cette direction pour des Collatz généralisés.

## Verdict : ÉCHEC mais piste métaphysique

(α) L'analogie Goodstein **ne se construit pas** : aucune fonction ordinale naturelle ne décroît sous T.

(β) L'analogie *suggère* que Collatz pourrait nécessiter de "monter dans les ordinaux", ce qui expliquerait pourquoi aucune preuve finitaire n'aboutit.

(γ) C'est purement spéculatif — aucune preuve formelle.

## Prochaine direction

Itération 31 : essayer la voie inverse — chercher un **contre-exemple** par recherche dirigée, en supposant qu'une orbite divergente existe et qu'elle aurait une signature particulière (E/J → log₂ 3⁻). Si on peut prouver que l'absence de tel contre-exemple force la conjecture, on a une preuve par exclusion.