# Itération 386 — Collatz prouvé sur F_p[x] ! Comparaison avec ℕ

## Résultat (Hicks-Mullen-Yucas-Zavislak puis raffinement)

**Théorème (preuve complète)** : sur l'anneau de polynômes F_p[x] avec p premier, l'analogue de la fonction de Collatz convergente, **avec borne explicite O(deg(f)^1.5) sur le temps d'arrêt**.

C'est un résultat **fini, prouvé, peer-reviewed**. Pas une conjecture.

## Pourquoi sur F_p[x] et pas ℕ ?

La différence cruciale :

| Propriété | ℕ | F_p[x] |
|-----------|---|--------|
| Norme/taille | log n | deg(f) |
| Division par 2 | -log 2 (Archimédien) | deg réduit (combinatoire) |
| Multiplication par 3 | +log 3 (Archimédien) | deg préservé/réduit (différent) |
| Comportement | log additive | discret/finitaire |

Sur F_p[x], la "taille" est le **degré** qui ne grandit pas sous l'opération équivalente. Donc l'orbite reste dans un espace fini de polynômes de degré borné, et la finitude force la périodicité.

Sur ℕ, log n peut grandir sans borne sous T (e.g. T(27) → 9232). Pas de finitude immédiate.

## Conséquence pour mon analyse

L'analogue F_p[x] **fonctionne** précisément parce que l'opération préserve le degré (ou le réduit). Pour ℕ, l'opération **peut augmenter la taille** (3n+1 > n pour n ≥ 1), donc nécessite un argument de retour à un point fixe.

C'est l'**asymétrie fondamentale** que mon iter 04 (Lyapunov) et iter 28 (métrique mixte) ont identifiée : la dynamique sur ℕ n'a pas de structure "préservée" comme F_p[x].

## Mon idée originale 10 : transfer F_p[x] → ℕ via réduction modulo p

Si on regarde ℕ → F_p[x] via n ↦ polynôme représentant n en base p, alors :
- Pour n pair en base 2 : opération T donne n/2 = "shift à droite". Sur F_2[x], correspond à f/x.
- Pour n impair : T(n) = 3n+1. Sur F_2[x], pas une opération simple (3 ≡ 1 mod 2, donc 3f+1 = f+1).

Donc sur F_2[x], l'analogue est f → (f+1)/x si f(0)=1, et f/x si f(0)=0. **Différent de T sur ℕ**.

Pour récupérer la vraie dynamique de T sur ℕ via F_2[x], il faudrait suivre les retenues, qui font la non-localité de T sur les bits (mon iter 27, AC 2D).

Donc l'analog F_p[x] est **fondamentalement différent** de Collatz sur ℕ. La preuve sur F_p[x] ne transfert pas.

## Verdict

C'est un **résultat finit, complet, important**, MAIS il **ne** prouve **PAS** Collatz sur ℕ. Il identifie la **frontière** entre cas tractable et non tractable.

ÉCHEC pour ℕ, mais leçon claire : la dynamique sur ℕ exige des techniques qui n'ont pas d'analog F_p[x].

Sources :
- [Hicks-Mullen-Yucas-Zavislak](https://www.sciencedirect.com/science/article/abs/pii/S1071579723001077)
- [arXiv 1610.02545](https://arxiv.org/abs/1610.02545)
- [F_p[x] generalization](https://dl.acm.org/doi/10.1016/j.ffa.2024.102473)
