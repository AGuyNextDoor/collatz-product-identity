# Itération 44 — Intégrabilité / équations de Painlevé

## Tentative

Une équation différentielle ou de récurrence est dite intégrable si elle admet une famille à un paramètre d'invariants. Syracuse en a-t-elle une ?

## Analyse

Test de Painlevé : une récurrence ν(n+1) = F(ν(n)) est intégrable au sens de Painlevé si la singularité de F est mobile et de type analytique (pas branchement essentiel).

Pour T : la "singularité" est la dichotomie pair/impair, qui n'a pas d'analogue dans la théorie de Painlevé (qui s'applique aux fonctions continues complexes). Donc le test n'est pas applicable.

Alternative : test de la "complexité algébrique" (Dynkin diagram, croissance polynomiale du degré itéré). Pour T, le degré comme fonction rationnelle de n... mais T n'est pas une fonction rationnelle.

## Verdict : ÉCHEC d'emblée

L'intégrabilité est un concept analytique-complexe ; T est essentiellement combinatoire-arithmétique. Aucune compatibilité.

## Prochaine direction

Itération 45 : approche **physique statistique** — modèle de spin avec couplage 2-adique et hamiltonien Syracuse.