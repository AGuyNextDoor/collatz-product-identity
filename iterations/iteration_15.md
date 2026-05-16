# Itération 15 — Rigidité diophantienne pour orbites divergentes

## Hypothèse

Supposons qu'il existe n₀ avec orbite divergente : T^k(n₀) → +∞. Notons k_j la suite des indices où T^{k_j}(n₀) est impair, et e_j le nombre de pas pairs entre k_j et k_{j+1}. Alors

  T^{k_{j+1}}(n₀) = (3 · T^{k_j}(n₀) + 1) / 2^{e_j}

ce qui se réécrit, en désignant a_j := T^{k_j}(n₀) (impair) :

  a_{j+1} = (3 a_j + 1) / 2^{e_j}

avec e_j ≥ 1. Itéré,

  a_J · 2^{E_J} = 3^J · a_0 + R_J  où E_J = Σ e_j et R_J = Σ_{j=0}^{J−1} 3^{J−1−j} · 2^{e_{j+1}+...+e_{J−1}}

Pour que l'orbite diverge, il faut a_J → ∞, donc 3^J · a_0 → ∞ plus vite que 2^{E_J}.

Concrètement : 3^J / 2^{E_J} → ∞, soit J · log 3 > E_J · log 2, soit E_J / J < log 3 / log 2 ≈ 1.585.

## Le verrou

Sur orbite typique, E_j / J ≈ log 3 / log 2 par drift (itération 01). Donc une orbite divergente exige E_J/J **strictement inférieur** à 1.585 en moyenne. C'est numériquement plausible mais aucune borne effective ne le prouve **ou ne l'exclut**.

## Test : distribution empirique de E/J sur orbites longues

```
         n        E      J      E/J
        27       70     41   1.7073
        97       75     43   1.7442
      6171      165     96   1.7188
  27114424       93     43   2.1628
 670617279      616    370   1.6649
9780657630      707    425   1.6635

  Orbites σ > 300 sur n ≤ 10⁶ : count=5617, E/J moyen=1.7483, min=1.6872, max=1.7706
```

**Observation forte** : pour toutes les orbites observées, E/J > 1.665 > log₂ 3 ≈ 1.585. Aucune orbite ne s'approche du seuil critique.

## Verdict : ÉCHEC (mais piste intéressante)

(α) Le critère "E/J → log₂ 3" est *nécessaire* pour une orbite divergente, mais empiriquement, **toutes les orbites convergentes ont E/J strictement supérieur**.

(β) Pour prouver "pas de divergence" via cet angle, il faudrait montrer que **toute** orbite de Syracuse a E_J / J ≥ log₂ 3 + ε pour un ε > 0 uniforme. Aucune technique connue ne le fait.

(γ) Cet argument suggère cependant que la conjecture est "presque trivialement vraie" : une orbite divergente exigerait une suite très spécifique de parités, en quantité de mesure nulle d'après Tao — exactement ce qu'on savait déjà.

## À retenir

C'est probablement le plus proche qu'on puisse arriver d'une "explication intuitive" de la conjecture : les orbites de Syracuse ont un excès systématique de pas pairs sur log₂ 3 · pas impairs. Mais quantifier ε > 0 = preuve.

## Prochaine direction

Itération 16 : tentative de borner ε > 0 par un argument de comptage sur les chemins. Si le nombre de séquences de parités possibles à E/J = log₂ 3 + δ croît comme exp(c·N·δ²), un argument de grandes déviations donnerait peut-être une borne uniforme.
