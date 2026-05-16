# Itération 11 — Complexité de Kolmogorov de l'orbite

## Hypothèse

L'orbite (T^k(n))_{k≥0} a une description par la donnée de n plus une suite de bits de parité (a_1, a_2, ..., a_k) ∈ {0,1}^k. Si on peut montrer que K(T^k(n) | n) ≤ c · log k + O(1) (complexité sublinéaire), alors l'orbite est essentiellement périodique modulo croissance, ce qui force l'arrêt.

## Détail

D'après l'itération 06 (conjugaison de Lagarias) :
  T^k(n) = (3^a · n + b_k) / 2^k  où a = nombre de pas impairs, b_k entier dépendant de la séquence de parités.

Donc T^k(n) est entièrement déterminé par n et la séquence des k parités. Or pour qu'il y ait une orbite divergente, il faudrait une séquence infinie de parités telle que la formule ci-dessus reste entière, positive, et diverge.

**Argument** : la fraction de séquences (a_1, ..., a_k) compatibles avec la condition "T^k(n) entier" décroît exponentiellement en k pour n donné. Si on quantifie correctement, on obtient que l'ensemble des n avec orbite divergente est de cardinal nul.

## Pourquoi ça achoppe encore

(α) "Cardinal nul" en complexité de Kolmogorov ≠ "vide". La compressibilité ne prouve pas l'inexistence.

(β) La compatibilité "T^k(n) entier" est automatique par construction de la dynamique. La vraie contrainte est "T^k(n) > 0 pour tout k", ce qui est trivialement vrai. Aucune contrainte non triviale.

(γ) Ce que cet argument donne réellement : presque toute séquence (a_1, ..., a_k) ne provient pas d'un entier n. Mais cela ne dit rien sur les séquences qui en proviennent.

## Test : entropie empirique de la séquence de parités

```
       n   len   H_bin  zip_ratio
      27   111  0.9502    0.3243
      97   118  0.9463    0.3220
     871   178  0.9469    0.2809
   6171   261  0.9490    0.2299
27114424   136  0.9002    0.3162
670617279  986  0.9546    0.1440
```

Entropie binaire ≈ 0.95 (max = 1). Les séquences de parités sont **essentiellement incompressibles** marginalement (modulo overhead zip).

## Verdict : ÉCHEC

Les parités sont aléatoires-comme — incompressibles. Donc l'argument "K(orbite) sublinéaire" ne fonctionne pas. Au contraire, l'orbite contient autant d'information que sa longueur. Aucune preuve par théorie de l'information ne s'applique.

C'est cohérent avec l'analyse de Lagarias (itération 06) : la conjugaison Q transporte la mesure de Lebesgue uniforme sur ℤ_2 vers la mesure de Haar — la séquence de parités d'un n typique est i.i.d. Bernoulli(1/2).

## À retenir

L'incompressibilité de la séquence de parités est en elle-même un argument *pour* la véracité de Collatz (les orbites se comportent comme du bruit aléatoire avec drift négatif, donc descendent), mais c'est précisément l'heuristique probabiliste de l'itération 01 — pas une preuve.

## Prochaine direction

Itération 12 : modèle de branchement multitype. Voir T comme processus de branchement où chaque entier "donne naissance" à 2n (parent) et (n−1)/3 si admissible. Si le processus est sous-critique, extinction = arrêt.
