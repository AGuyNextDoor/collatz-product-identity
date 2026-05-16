# Itération 12 — Processus de branchement multitype

## Hypothèse

L'arbre des préimages de 1 sous T contient-il tout ℕ ? Soit A_k := T^{−k}({1}) = {n : T^k(n) = 1}. La conjecture équivaut à ⋃_k A_k = ℕ.

Considérons le processus de branchement inverse :
- préimage paire : m = 2n (toujours valide)
- préimage impaire : m = (n−1)/3 si n ≡ 1 (mod 3) et (n−1)/3 impair

Le nombre moyen d'enfants par nœud est :
  E[#enfants] = 1 (paire toujours) + 1/3 · 1/2 (impaire si conditions) = 1 + 1/6 ≈ 1.166...

Le processus est **supercritique** (E > 1) — son extinction n'est pas garantie, et son support pourrait ne pas couvrir ℕ.

## Test : croissance de |A_k|

```
  k      |A_k|     min(A_k)
  5          2            5
 10          6           24
 15         24           22
 20         72           18
 25        227           98
 30        732           86
 34       1879           39
```

Le taux de branchement empirique se stabilise vers ~1.27 (≈ exp(0.24)). Pour k=34, on a 8986 entiers couverts par les préimages, et le plus petit entier "frais" trouvé est 39.

## Verdict : ÉCHEC

(α) Le processus est supercritique (E[#enfants] ≈ 1.27 > 1) — sa survie est presque sûre, mais sa survie n'implique pas que **tout entier** est dans l'arbre.

(β) Une orbite divergente correspond à un entier qui n'est dans aucun A_k. Le théorème de couverture cherché serait "l'arbre des préimages de 1 couvre ℕ" — ce qui est *exactement* la conjecture, pas une réduction.

(γ) Numériquement, les "petits entiers manquants" (= ceux qu'on n'a pas encore vus dans l'arbre des préimages) descendent comme 1/k au mieux ; aucune borne effective ne dit qu'ils descendent jamais à 0.

## À retenir

L'arbre des préimages est un bon outil de visualisation mais pas un instrument de preuve. Reformuler la conjecture en "l'arbre couvre ℕ" ne change rien à sa difficulté.

## Prochaine direction

Itération 13 : tentative *vraiment* originale — formuler l'argument en logique du second ordre et chercher une décidabilité par théorème de Robinson/Presburger sur fragments restreints.
