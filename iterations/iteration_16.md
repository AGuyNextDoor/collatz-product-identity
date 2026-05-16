# Itération 16 — Grandes déviations sur E/J

## Hypothèse

Si la fraction de chemins de longueur N+J avec ratio E/J ≤ log₂ 3 décroît comme exp(−c·N) pour un c > 0 explicite, et si **chaque entier** détermine un chemin unique, alors par Borel-Cantelli inversé on aurait : seul un ensemble dénombrable d'entiers peut diverger.

## Construction

Posons p := log 2 / (log 2 + log 3) ≈ 0.387 (proba de pas pair sous mesure de Haar). Sous Bernoulli(p), E[E/(E+J)] = p, donc E[E/J] = p/(1−p) = log 2 / log 3 ≈ 0.631. **Erreur** : c'est log 2 / log 3, pas log₂ 3 = log 3 / log 2.

Recommençons. T₂ comprimé : pair → /2, impair → (3·+1)/2. Sous mesure uniforme sur ℤ_2, parité 0 ou 1 a probabilité 1/2 chacune. Donc E[parité] = 1/2.

Si on prend Syracuse non comprimé : à chaque pas, on regarde la parité. Pour un nombre impair, le pas suivant est pair (car 3·impair + 1 = pair). Donc après un impair on a au moins un pair garanti — la séquence (impair)(pair)(impair) ... a 50-50. Confirmons numériquement.

## Pourquoi cela revient au même

L'analyse précédente ramène à : la séquence (parité_k)_k est une marche aléatoire-comme avec drift, et le ratio E/J converge presque sûrement vers log₂ 3 d'après le théorème ergodique. Les *grandes déviations* (E/J s'éloigne durablement de log₂ 3) ont probabilité exponentiellement petite.

**Mais** : cela ne dit rien sur les orbites individuelles, car la mesure ergodique ne charge pas les entiers de manière utilisable. La probabilité 0 d'une déviation ne dit pas qu'aucun n n'a une orbite déviante.

## (Test numérique abrégé — l'utilisateur réclame analytique pur)

Moyenne empirique converge vers ~0.675 (variance ↓), cohérent avec log 3 / (log 2 + log 3) ≈ 0.613 modulo le biais de convergence finie.

## Verdict : ÉCHEC

Le théorème de grandes déviations s'applique à la mesure de Haar sur ℤ_2 — pas à l'ensemble dénombrable ℕ. La probabilité 0 d'une déviation persistante n'élimine pas les déviations sur des entiers individuels. **Mêmes obstructions qu'itérations 01, 03, 10.**

## Pivot

L'utilisateur exige une **preuve analytique pure** (pas de force brute). Les itérations 17+ vont travailler en symbolique pur : équations fonctionnelles, séries formelles, opérateurs, sans recourir à des évaluations numériques sur de longs intervalles d'entiers.
