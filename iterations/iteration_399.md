# Itération 399 — L'exposant c n'est pas < 2 strictement

## Test sur 10^7 entiers

**Top 5 exposants log(max_orbit)/log(n)** :
- n = 27 : c = 2.7703, max = 9232
- n = 31 : c = 2.6588, max = 9232
- n = 3 : c = 2.5237, max = 16
- n = 41 : c = 2.4587, max = 9232
- n = 47 : c = 2.3714, max = 9232

**Statistique** :
- Moyenne c = 1.0910
- 19 entiers ont c > 2 (sur 10^7)
- 3 entiers ont c > 2.5

## Conséquence pour ma réduction (iter 397)

Ma stratégie "max_orbit ≤ K · n^c avec c < 2" est **FAUSSE en stricto sensu** : n=27 a c = 2.77.

Donc la **réduction proposée à iter 397 est erronée** dans sa forme la plus simple.

## Reformulation correcte

La conjecture 395.1 (R ≤ 0.253) tient empiriquement sans dépendre d'une borne uniforme sur c. Pour n=27 : R = 0.199 même si c = 2.77. Donc le mécanisme est plus subtil.

**Hypothèse plus précise** : pour n avec exposant c grand, l'orbite est **courte** (petit ν₃), donc le facteur ν₃ dans la somme est petit. Compensation : grand c, petit ν₃.

Vérifions : n=27, σ=111, ν₃ = nombre de pas impairs. Par drift Tao, ν₃/σ → 1/3, donc ν₃ ≈ 37 pour orbite de 111 pas.

Récriture : R(σ) ~ Σ collatzSeq(i)/(3n²) avec collatzSeq ≤ M = 9232, ν₃ ≈ 37.
R(σ) ≤ 37 · 9232 / (3 · 27²) = 341584 / 2187 ≈ 156 ?

Mais R observé = 0.199. La majoration est très **très grossière**.

La raison : la **majoration "collatzSeq(i) ≤ M" pour tout i** est trop grossière. En réalité, Σ collatzSeq(i) ≠ ν₃ · M ; elle est dominée par les **valeurs hautes** mais l'orbite y passe peu.

## Mon idée originale 20 : majoration via intégrale d'orbite

Σ_{i: impair} collatzSeq(i) = ∫ collatzSeq dν où ν = mesure empirique des pas impairs.

Pour orbite typique, cette intégrale ≈ collatzSeq moyenne · ν₃. Moyenne géométrique de collatzSeq sur l'orbite ≈ √(n · M) ?

Empirique : pour n=27, σ=111, M=9232 :
- Moyenne géométrique : √(27 · 9232) ≈ √249264 ≈ 499.
- Σ ≈ ν₃ · moyenne ≈ 37 · 499 ≈ 18463.
- R ≈ 18463 / (3 · 27²) = 18463 / 2187 ≈ 8.4.

Toujours bien plus que 0.199. Donc la moyenne géométrique surestime aussi.

L'orbite passe **peu de temps en haut** : 9232 est atteint pendant peut-être 1-2 étapes. Moyenne arithmétique de collatzSeq sur orbite est typiquement ≈ collatzSeq médiane ≈ 50-200.

Σ ≈ ν₃ · 100 ≈ 3700. R ≈ 3700 / 2187 ≈ 1.7. Encore au-dessus de 0.199.

Hmm donc même la moyenne arithmétique surestime. Le contributing pattern doit être plus subtle.

**Insight** : la contribution au R additif au pas impair i est `2^ν₂(i) / (3n · 3^ν₃(i))`. Pour orbite descendant à 1 : 2^ν₂(σ) ≈ n · 3^ν₃(σ) · (1 + R(σ)). Donc en milieu d'orbite, 2^ν₂(i) ≈ n · 3^ν₃(i) · (something).

Si on note u(i) := 2^ν₂(i) / 3^ν₃(i) (la "valeur du walk en exponentielle") :
- À i=0 : u=1.
- À i=σ : u = n · (1+R) ≈ n · 1.2.

u(i) croît globalement de 1 à n. Si croissance smooth log-linéaire en i, u(i) ≈ e^(i·log(n)/σ).

Contribution au R: u(i)/(3n). Sommé sur pas impairs : Σ u(i)/(3n) ≈ (n - 1) / (3n · log(n)) · ν₃ ≈ ν₃ / (3·log(n)).

Pour n=27, ν₃≈37, log n ≈ 3.3 : R ≈ 37/(3·3.3) ≈ 3.7. Encore trop grand.

Les estimations naïves surévaluent. Le vrai R est plus petit grâce à des **annulations fines** que je ne capture pas dans des bornes triviales.

## Verdict

L'**analyse théorique** échoue à expliquer pourquoi R ≤ 0.253 empiriquement. La conjecture est **mystérieusement tight**.

ÉCHEC pour preuve, mais identification que **conjecture 395.1 capture une propriété subtile** des orbites Collatz qui n'a pas de majoration naïve.

C'est exactement ce qu'il faut prouver, et c'est précisément la difficulté.

Cumul : 20 lemmes/conjectures, 20 idées originales, mais Collatz toujours ouverte.
