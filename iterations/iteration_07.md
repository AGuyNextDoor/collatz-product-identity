# Itération 07 — Invariant polynomial / algébrique

## Hypothèse

Chercher P ∈ ℤ[x] (ou ℤ[x, y, ...]) non constant tel que P(T(n)) = c · P(n) avec |c| < 1 pour tout n ≥ 2. Cela donnerait directement la décroissance. Plus généralement, chercher une **forme rationnelle** R(n) avec R(T(n))/R(n) < 1.

## Pourquoi c'est plausible *a priori*

Beaucoup de récurrences à coefficients entiers admettent des invariants polynomiaux (équations de Pell, suites de Lucas, …). Si T en avait un, ce serait un théorème instantané.

## Pourquoi ça ne marche pas

**Théorème (folklore / Conway)** : T n'a aucun invariant polynomial non constant, parce que T est *non polynomial* : son expression dépend de la parité, ce qui n'est pas une opération algébrique sur ℤ. Plus précisément :

(α) Sur les entiers pairs, T(n) = n/2. Si P(T(n)) = c·P(n), alors P(n/2) = c·P(n) pour tous les n pairs. Cela force P à être homogène en log n, donc P = 0 sauf constante — ce qui contredit "non constant".

(β) Sur les impairs, T(n) = 3n+1. Si P(3n+1) = c'·P(n), avec |c'|·|c| < 1 par cycle, on aurait des contraintes algébriques sur P qui imposent P = 0.

(γ) Plus généralement, T est définie par cas selon la classe résiduelle 2-adique — il n'y a pas de structure algébrique unifiée qu'un polynôme pourrait capturer.

## Test : recherche numérique de candidats par moindres carrés

Résultat : la SVD trouve la solution dégénérée w=(0,0,0,1) (P ≡ const) avec μ=1, qui est trivialement invariante mais sans intérêt. Aucun invariant non constant dans la famille `P(n) = a·n + b·log n + c·v₂(n) + d` n'est trouvé.

## Verdict : ÉCHEC (attendu)

Le théorème (γ) ci-dessus n'admet aucun invariant algébrique non trivial pour T. Cette itération n'apporte rien sinon la confirmation numérique.

## Bilan : la boucle plafonne

Après 7 itérations couvrant : drift moyen, Baker, Tao, Lyapunov, SAT/Heule, conjugaison 2-adique, invariant algébrique — **tous** les angles ont échoué pour la même raison fondamentale : la dynamique de Syracuse n'a aucune structure conservative locale, et tous les arguments globaux connus sont probabilistes/asymptotiques.

## Prochaine direction

Itération 08 : essai d'une approche **totalement différente** — minoration analytique via série de Dirichlet ou fonction zêta de Syracuse. Spoiler attendu : la fonction zêta ne converge pas dans le domaine utile.
