# Itération 222 — Réseau de Petri du graphe inverse (MDPI 2025)

## Idée

Modéliser la dynamique inverse de T comme un **réseau de Petri** :
- Places : entiers n.
- Transitions : règles inverses (n ← 2n toujours ; n ← (n−1)/3 si conditions).
- Marquage initial : jeton sur 1.

La propagation des jetons explore l'arbre des préimages.

## Analyse

C'est essentiellement la même chose que l'itération 12 (branching process) en langage Petri net. Les théorèmes de réseaux de Petri pertinents :
- **Décidabilité du problème d'atteignabilité** (Mayr 1981) : oui, mais EXPSPACE-complet.
- **Liveness** : la propriété "tout entier est atteint" est équivalente à Collatz.

L'angle Petri net **reformule** Collatz comme une question d'atteignabilité dans un Petri net infini, mais Mayr et al. traitent les Petri nets finis. Pour les infinis avec règles non bornées, la décidabilité tombe.

## Verdict : ÉCHEC

(α) Reformulation pure, sans simplification.
(β) Les théorèmes de décidabilité Petri net ne couvrent pas les Petri nets infinis comme celui de Collatz.

## Source

[MDPI 2025 article](https://www.mdpi.com/2078-2489/16/9/745) — "A Novel Approach to the Collatz Conjecture with Petri Nets".

ÉCHEC.
