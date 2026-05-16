# Itération 36 — Modèle de Markov caché (HMM) de l'orbite

## Idée

Modéliser l'orbite comme un processus à états cachés :
- État caché : « régime » de l'orbite (croissance, descente, plateau).
- Observation : parité courante.

Apprendre un HMM optimal sur les orbites de Syracuse et chercher dans la matrice de transition une structure qui force la convergence.

## Construction

États : Q1 (descente, beaucoup de pairs), Q2 (montée, beaucoup d'impairs), Q3 (mixte).
Émissions : 0 (pair), 1 (impair).
Transitions et émissions à estimer.

Si la transition Q2 → Q1 a probabilité 1 après finitude, le HMM force la descente.

## Analyse

C'est un modèle **descriptif**. Il peut s'ajuster aux données empiriques de Syracuse mais ne **démontre** rien.

Pour démontrer, il faudrait :
1. Construire le HMM analytiquement (pas par fit).
2. Prouver une propriété asymptotique (e.g. matrice irréductible apériodique → distribution stationnaire unique).
3. Lier la distribution stationnaire à la convergence vers 1.

L'étape 1 est circulaire (le HMM dépend de T), l'étape 3 nécessite un saut probabiliste-déterministe (encore une fois).

## Verdict : ÉCHEC

Le HMM est un outil empirique, pas un outil de preuve. Il reproduit l'heuristique probabiliste (iter 01) avec plus de paramètres.

## Prochaine direction

Itération 37 : essai d'une approche **quantum walk** — chaque pas T est un mouvement dans un espace de Hilbert avec deux opérateurs unitaires partiels.