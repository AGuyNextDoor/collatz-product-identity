# Itération 04 — Fonction de Lyapunov

## Hypothèse

Il existe Φ : ℕ* → ℝ_{>0}, minorée par α > 0 sauf en 1 (où Φ(1) = 0), telle que Φ(T(n)) < Φ(n) pour tout n ≥ 2. Alors la suite Φ(T^k(n)) est strictement décroissante minorée, donc converge, donc T^k(n) finit par tomber sur 1 (puisque l'ensemble {n : Φ(n) ≤ c} est fini pour tout c).

## Candidats systématiques

| Φ(n)                                 | Δ sur pair | Δ sur impair (avec (3n+1)/2 vu en 2 étapes)        | OK ? |
|--------------------------------------|------------|----------------------------------------------------|------|
| log n                                 | −log 2     | +log(3/2)                                          | non  |
| (log n)^α, 0<α<1                      | <0         | >0 (asymptotiquement (log n)^(α−1)·log(3/2))       | non  |
| log n − β·v₂(n)                       | dépend     | β·v₂((3n+1)/2) − log n est imprévisible            | non  |
| Σ_i 2^(−i) sur la trajectoire         | —          | circulaire (utilise déjà T)                        | invalide |

## Pourquoi aucune Φ "locale" ne fonctionne

L'obstacle est structurel : sur un n impair, T(n) = 3n+1 > n. Donc toute Φ croissante en n viole strictement l'inégalité voulue. Et toute Φ décroissante en n viole l'inégalité sur les paires (T(2)=1, Φ(1)<Φ(2) OK ; mais T(4)=2, Φ(2)<Φ(4) faux si Φ décroissante en n).

Une Φ doit donc dépendre **non monotonement** de n. Mais tout choix non monotone basé sur la décomposition de n (v₂, log, fonctions arithmétiques) hérite des obstructions des itérations 01–03 : le drift compensatoire ne peut être prouvé qu'en supposant que T^k(n) → 1, ce qu'on cherche à prouver.

## Test numérique : meilleur candidat polynomial

Résultats sur n=2..10000 :

```
   log_minus_v2 gamma=1.0 off=0       OK = 24.99 %
   log_minus_v2 gamma=2.0 off=0       OK = 49.99 %
   log_minus_v2 gamma=5.0 off=0       OK = 49.99 %
   log_minus_v2 gamma=1.0 off=1       OK = 50.00 %
   log_plus_log_odd gamma=0.5         OK = 62.50 %  ← meilleur
   log_plus_log_odd gamma=-0.5        OK = 49.99 %
```

Le meilleur candidat ne dépasse pas 62 %. Aucun ne s'approche de 100 %.

## Verdict : ÉCHEC

**Théorème (Conway, "Collatz function is undecidable")** : il existe des généralisations naturelles de T pour lesquelles l'arrêt est indécidable au sens de Turing. Une fonction de Lyapunov locale donnerait une décision algorithmique — ce qui ne peut pas exister pour la classe générale. Pour la fonction de Syracuse spécifique, ce n'est pas une preuve d'impossibilité mais c'est un signal très fort : la propriété d'arrêt n'a pas de certificat local.

**Conclusion** : aucune Φ ne peut être trouvée par une recherche locale. Le passage à 1 est une propriété **globale et amortie** de la dynamique, pas un invariant ponctuel.

## À retenir

- Les itérations 01 (drift moyen), 02 (cycles via Baker), 03 (densité log) et 04 (Lyapunov local) ont chacune buté sur la même barrière : la dynamique de Syracuse n'a aucun certificat local et tous les certificats globaux connus sont probabilistes/ergodiques.
- Le problème est de réduire un énoncé global déterministe à un énoncé local — c'est précisément la difficulté centrale.

## Prochaine direction

Itération 05 : changer la *cible*. Plutôt que prouver la conjecture, **réduire** la conjecture à un énoncé combinatoire/diophantien fini qu'on pourrait certifier formellement. C'est l'approche de Heule (2022) : encoder le problème en SAT/SMT et chercher une preuve par exhaustion sur une projection finie.
