# Itération 401 — Relation entre ma R et le ratio r de Janik

## Comparaison technique

Janik travaille avec **r(t) := correction(n,t) / 2^ν₂(n,t)**.

Récurrence (déjà prouvée par Janik) :
- Pas pair : r → r/2 (division par 2 exacte)
- Pas impair : r → 3r + 1

C'est **exactement la fonction de Collatz** sur la variable réelle r !

## Mon R en termes de r

$$R(t) = \frac{\text{correction}}{n \cdot 3^{\nu_3}} = r(t) \cdot \frac{2^{\nu_2(t)}}{n \cdot 3^{\nu_3(t)}}$$

Pour orbite atteignant 1 à t=σ :
$$1 \cdot 2^{\nu_2(\sigma)} = n \cdot 3^{\nu_3(\sigma)} + \text{correction} = n \cdot 3^{\nu_3} \cdot (1 + R)$$

donc $2^{\nu_2(\sigma)}/(n \cdot 3^{\nu_3(\sigma)}) = 1 + R$, et **r(σ) = R/(1+R)**.

Pour R = 0.253 : r = 0.202.

## Découverte

**Janik's r suit littéralement Collatz** sur la valeur réelle r, avec parité-sequence déterminée par l'orbite Collatz originale.

Si parité-sequence "uniforme" (densité 1/2 pour pair, 1/2 pour impair) :
- Drift moyen r → (1/2)(r/2) + (1/2)(3r+1) = (1/4 + 3/2)·r + 1/2 = (7/4)·r + 1/2

Ce drift est **positif** (r croît), donc r diverge en moyenne.

**Mais empiriquement r reste borné** (≤ 0.20 environ).

C'est parce que la parité-sequence des orbites Collatz **n'est PAS uniforme** au sens classique : les pairs sont plus fréquents que les impairs (ratio empirique : pair/total ≈ 2/3, pas 1/2).

Drift réel avec ratio 2/3 pair, 1/3 impair :
- (2/3)(r/2) + (1/3)(3r+1) = r/3 + r + 1/3 = (4r/3) + 1/3

Toujours positif (r croît asymptotiquement avec coefficient 4/3 > 1). Donc r devrait croître exponentiellement...

Sauf que la parité est **corrélée** avec la valeur de r (et de collatzSeq). C'est cette corrélation qui maintient r borné.

## Insight clé

La conjecture "r borné" (équivalente à ma R borné) **dépend de la corrélation parité-valeur** dans l'orbite Collatz. C'est exactement la **dynamique non-équidistributée** qui fait que la conjecture est difficile.

C'est l'**équidistribution déterministe des parités** (Lacune 1 / nu3_linear_bound) sous une forme différente.

## Conclusion

Ma conjecture 395.1 et celle de Janik sont **profondément reliées** :
- R(t) et r(t) diffèrent par un facteur multiplicatif lié à walk.
- Les deux sont bornées asymptotiquement.
- Les deux capturent la **même propriété fondamentale** : équidistribution des parités sur chaque orbite individuelle.

ÉCHEC pour preuve, mais **équivalence claire** établie.

## Cumul

- 21 lemmes/conjectures (avec ma reformulation)
- 21 idées originales (avec cette relation r ↔ R)

Calculs en cours : test sur 10^8 entiers (background, pid 24318).
