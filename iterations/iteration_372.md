# Itération 372 — IDÉE ORIGINALE : graphe planaire de Collatz et invariants topologiques

## Hypothèse

L'arbre des préimages de 1 sous T peut être plongé dans ℝ² comme un graphe planaire. Chaque nœud représente un entier, chaque arête représente T (ou T^{-1}). Question : ce graphe planaire a-t-il un **invariant topologique non trivial** (genre, nombre de boucles, etc.) qui caractérise la véracité de Collatz ?

## Analyse

L'arbre des préimages, s'il couvre ℕ (Collatz vraie), est topologiquement un **arbre infini** (genre 0, simplement connexe). Si Collatz est fausse, il existe au moins un autre arbre disjoint (orbite divergente ou cycle non trivial), donc le **nombre de composantes connexes** ≥ 2.

Donc **Collatz ⇔ Sch(T) a 1 composante connexe**.

C'est trivialement vrai mais c'est une caractérisation propre.

## Comment exploiter cette caractérisation ?

Tentons de prouver "1 composante connexe" sans supposer Collatz.

Soit G_K le sous-graphe de Sch(T) contenant tous n ≤ K. Quand K → ∞, on a :
- |sommets(G_K)| = K
- |arêtes(G_K)| = K - 1 si G_K est un arbre, K si G_K a un cycle.

Tout entier n ≤ K a exactement une arête sortante (n → T(n)). Donc arête(G_K) = K - 1 si tout T(n) avec n ≤ K appartient à G_K. Sinon, certaines arêtes "sortent" de G_K vers des nœuds > K.

Pour Collatz vraie : toutes les orbites convergent à 1, donc pour K grand, G_K = arbre des préimages de 1 ∩ [1, K]. Comme une orbite peut monter brièvement (cf 27 → 9232), G_K n'est PAS l'union des orbites de [1, K] complètes ; il faut prendre l'union avec un peu d'extension.

## Conséquence : **invariant de connexité borné**

Définissons **c(K) := nombre de composantes connexes de G_K en restriction**. Pour Collatz vraie : c(K) reste borné (en fait c(K) → 1 quand K grand).

Pour Collatz fausse : c(K) → ∞ (au moins 2 composantes asymptotiquement).

Test empirique : c(K) pour K = 100, 1000, 10000.

## Vérification computationnelle (esquisse)

Pour K = 100 :
- Orbites contenant entiers ≤ 100 : 27 (orbite max 9232), 97 (orbite max 9232), 871 (max ~10^6), etc.
- Si on prend le sous-graphe induit par [1, 100], il est probablement très fragmenté car les orbites quittent rapidement [1, 100].

Donc c(K) NE TEND PAS vers 1 dans ce sens "restriction à [1, K]" — il faut prendre la fermeture par orbite. Mais cela revient à supposer Collatz.

## Verdict : ÉCHEC

L'invariant topologique est **équivalent** à Collatz, pas un substitut. Comme à l'iter 25 (Schreier graph), la caractérisation est correcte mais ne fournit pas d'outil de preuve.

C'est ma **3e idée originale**, en échec pour les mêmes raisons structurelles. La leçon répétée : tout invariant **simple** est soit tautologique, soit équivalent à Collatz.

Pour vraiment franchir le mur, il faudrait construire un invariant **non trivialement équivalent** — c'est le défi que personne n'a résolu en 89 ans.

ÉCHEC.
