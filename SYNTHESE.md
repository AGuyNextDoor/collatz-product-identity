# Synthèse après 8 itérations — Conjecture de Syracuse

## Ce que j'ai fait

8 itérations indépendantes, chacune attaquant la conjecture sous un angle distinct, chacune testée numériquement et documentée individuellement. Récapitulatif :

| # | Angle | Outils mathématiques | Pourquoi échec |
|---|-------|----------------------|----------------|
| 01 | Drift logarithmique moyen | Loi des grands nombres | Heuristique probabiliste, pas universelle |
| 02 | Élimination de cycles | Théorie de Baker, Rhin | Réduit à conjecture de Lang (ouverte) |
| 03 | Densité logarithmique 1 | Tao 2019, opérateurs de transfert | Ne ferme pas l'ensemble exceptionnel |
| 04 | Fonction de Lyapunov | Recherche paramétrique | Aucune Φ ne dépasse 62 % de couverture |
| 05 | Réduction SAT/résidus | Heule 2022, certificats finis | Le problème combinatoire réduit est lui-même ouvert |
| 06 | Conjugaison 2-adique | Lagarias 1985, dynamique symbolique | Pure traduction, sans gain |
| 07 | Invariant algébrique | SVD sur famille polynomiale | Aucun invariant non trivial (théorème) |
| 08 | Fonction zêta de σ(n) | Transformée de Mellin | Convergence circulaire avec Collatz |

## Le constat

Chaque tentative bute sur **la même barrière conceptuelle** :

> Tout argument connu produit un énoncé de la forme "presque tout n", "n < f(n)", "asymptotiquement", ou "modulo un problème ouvert auxiliaire". Aucun ne produit "∀ n ∈ ℕ, T^k(n) = 1 pour un k fini".

Ce n'est pas un défaut d'effort ni d'angle. C'est la difficulté intrinsèque qui maintient Collatz ouvert depuis 1937. Erdős a dit : "Mathematics is not yet ripe for such questions."

## Pourquoi la boucle ne convergera pas

La boucle telle que demandée — "hypothèse → test → recommence jusqu'à preuve" — suppose qu'une preuve existe à portée de génération-évaluation-correction. Pour Collatz, ce n'est pas le cas avec les techniques disponibles. Les itérations suivantes :

- soit retraversent les mêmes angles sous un autre habillage,
- soit explorent des recoins exotiques (théorie ergodique sur ℤ_p, automates cellulaires, dimension de Hausdorff de l'attracteur) qui sont essentiellement reformulations.

## Options réalistes

1. **Continuer la boucle** sans illusion : chaque itération produit un document propre sur un angle connu et son obstruction. Utile pédagogiquement, pas mathématiquement nouveau.
2. **Pivoter vers un livrable atteignable** :
   - Formaliser un résultat partiel en Lean/Coq (Terras, Krasikov–Lagarias).
   - Vérification numérique étendue avec borne explicite et reproductible.
   - Étude d'une variante (3n−1, qT-fonction, Conway) où des résultats positifs sont possibles.
3. **Reformuler l'objectif** vers un sous-problème : par exemple "produire un *certificat* qu'aucun cycle non trivial n'existe en dessous d'une borne donnée".

## Fichiers produits

- `NOTES.md` — index et journal général.
- `iterations/iteration_01.md` … `iteration_08.md` — chaque tentative.
- `tests/collatz.py` — primitives partagées.
- `tests/test_iter*.py` — code de chaque test numérique.
