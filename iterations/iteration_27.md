# Itération 27 — Encodage en automate cellulaire 2D

## Idée originale

Représentons l'orbite de Syracuse comme un **automate cellulaire** :
- Espace : ℤ² (grille bidimensionnelle).
- État : 0 ou 1 par cellule.
- Configuration initiale : pour n ∈ ℕ, on écrit n en binaire le long de la ligne y = 0, puis on dispose successivement T^k(n) sur les lignes y = 1, 2, 3, ... (les bits de T^k(n) en binaire).

Question : la dynamique T se traduit-elle en une règle locale de transition entre lignes successives ?

## Analyse

Calcul de T sur le binaire :
- Si n pair (bit 0 final) : T(n) = n/2 = shift à droite, supprime le bit 0. Opération locale (shift).
- Si n impair (bit 1 final) : T(n) = 3n+1 = n + 2n + 1 = (sum à propagation).

L'addition n + 2n + 1 a une **propagation de retenue** qui n'est PAS locale au sens d'un automate. Pour calculer le k-ième bit de 3n+1, on doit savoir les bits 0, 1, ..., k de n (à cause des retenues).

Donc T n'est PAS un automate cellulaire de rayon borné. C'est un fait connu de la théorie des "shift maps".

## Variante : automate cellulaire « à mémoire »

Si on autorise une mémoire d'état additionnelle pour la retenue, alors :
- État = (bit de n, bit de retenue).
- Règle locale : pour calculer le bit k de 3n+1, on combine bit_k(n), bit_{k-1}(n) (pour 2n), et retenue précédente.

Cela donne un automate cellulaire à rayon 2 avec mémoire 1 bit. **C'est faisable.**

**Question** : la dynamique de cet automate cellulaire a-t-elle une **propriété de propagation finie** qu'un théorème de Garden-of-Eden traduirait en convergence ?

## Tentative

Le théorème de Garden-of-Eden (Moore–Myhill) : un automate cellulaire est surjectif ssi il n'a pas de configuration "jardin d'Éden" (sans préimage), ssi il est pre-injectif (les configurations finies différentes ont images différentes).

Si T est non-surjective au sens AC, alors il y a des configurations sans préimage = entiers qui ne sont jamais atteints par T à partir d'un autre entier.

Calcul : T : ℕ → ℕ a image dans {n : n ≡ 0, 1, 2, 4 (mod 6)} (car 2k et 3·odd+1). Plus précisément :
- Pairs : tout entier pair est T(2 · entier) = image.
- Impairs : T(2k+1) = 6k+4 ≡ 4 (mod 6). Donc impairs hors {1, 7, 13, 19, …} ≡ 1 (mod 6) ne sont **pas** dans l'image.

Donc beaucoup d'entiers sont des "jardins d'Éden". L'application T est très non surjective.

## Conséquence ?

L'image T(ℕ) = ℕ_pairs ∪ {6k+4 : k ≥ 0}. Cela ne donne pas d'information dynamique utile pour Collatz.

## Verdict : ÉCHEC

(α) L'encodage AC est techniquement possible mais ne dégage aucune symétrie ni théorème nouveau.

(β) La non-surjectivité de T est élémentaire et déjà notée par Lagarias.

(γ) Aucun théorème d'AC (Garden-of-Eden, équivalence Bernoulli, etc.) ne s'applique pour fermer la conjecture.

## Prochaine direction

Itération 28 : tentative *vraiment vraiment* originale — modèle **statistique-mécanique** à la Onsager. Encoder Syracuse comme un modèle d'Ising avec champ extérieur dépendant de la position, et chercher une transition de phase à 1/3.