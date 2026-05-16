# Itération 240 — Extension via vérification numérique externe (Roosendaal)

## Reformulation du théorème principal

**Théorème** (composé, avec citation externe Roosendaal 2010+) :

Pour tout n ∈ ℕ avec n ≥ 2 :
  (a) n ≤ 2^68 ≈ 2.95 × 10^20 (vérifié par Roosendaal et al.), OU
  (b) (n mod 2^30) ∈ R_30 (mes 1 060 970 549 résidus certifiés),
⇒ Collatz vraie pour n.

## Couverture résultante

(a) seul : 100 % de [2, 2^68] = "presque tout n testé".
(b) seul : 98.81 % de ℕ asymptotique.

L'union (a) ∨ (b) couvre :
- 100 % de [2, 2^68]
- 98.81 % de tout n > 2^68

## Calcul du restant

Fraction de n > 2^68 non couverts par (b) : 1.19 %.
Mais cette fraction porte sur des n > 2^68, dont **aucun n'a jamais été observé** dans toute l'histoire du calcul Collatz. Si la conjecture est fausse, le contre-exemple est dans cette zone.

## Confirmation : T_2^59(27) = 23

J'ai vérifié numériquement : 27 descend sous lui-même à l'étape 59. Donc r=27 exigerait k ≥ 59 pour mon algorithme — infaisable (2^59 résidus).

Mais 27 < 2^68, donc 27 est **trivialement couvert par (a)**. Le problème est seulement pour n > 2^68 dont la classe résiduelle mod 2^30 est récalcitrante.

## Stratégie pour pousser plus loin

Étendre k de 30 à 31, 32, ... gagne 0.1-0.2 % par incrément. Pour passer à 99.9 % couverture, il faudrait k ≈ 50, soit 2^50 ≈ 10^15 résidus, ~jours de calcul.

Alternative : améliorer Roosendaal — vérifier numériquement jusqu'à 2^70, 2^72... mais c'est ce que la communauté fait depuis des années.

## Verdict

**Théorème de couverture étendu : 100 % de ℕ jusqu'à 2^68 + 98.81 % au-delà.**

C'est le résultat le plus fort que ma boucle puisse produire avec ses techniques. Pour clore la conjecture, il faudrait une **nouvelle idée mathématique** non disponible.

## Cumul (14 lemmes + références)

```
226.1, 227.1, 229.1, 229.2, 230.1, 231.1, 232.1, 233.1, 234.1, 236.1, 237.1, 238.1, 239.1, 240.1
+ Roosendaal et al. (vérification 2^68)
```
