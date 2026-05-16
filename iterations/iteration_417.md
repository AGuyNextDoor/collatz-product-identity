# Itération 417 — Identité produit FORMALISÉE en Lean sans sorry

## Contenu

Quatre théorèmes nouveaux dans `CollatzProofs/CorrectionRatio.lean`, **tous prouvés sans `sorry`** :

```lean
theorem R_ratio_zero (n : ℕ) (hn : n ≥ 1) : R_ratio n 0 = 0

theorem R_ratio_step_even (n t : ℕ) (hn : n ≥ 1) (heven : collatzSeq n t % 2 = 0) :
    R_ratio n (t + 1) = R_ratio n t

theorem R_ratio_step_odd (n t : ℕ) (hn : n ≥ 1) (hodd : collatzSeq n t % 2 = 1) :
    (1 + R_ratio n (t + 1)) =
      (1 + R_ratio n t) * (1 + 1 / (3 * (collatzSeq n t : ℚ)))

theorem R_ratio_product (n : ℕ) (hn : n ≥ 1) (t : ℕ) :
    1 + R_ratio n t =
      (Finset.range t).prod
        (fun i => if collatzSeq n i % 2 = 1
                  then (1 + 1 / (3 * (collatzSeq n i : ℚ)))
                  else 1)
```

`R_ratio_product` est l'**identité produit générale** : pour TOUT n ≥ 1 et tout t ≥ 0,

$$1 + R(n, t) = \prod_{i < t, \, i \text{ pas impair}} \left(1 + \frac{1}{3 \cdot \text{collatzSeq}(n, i)}\right)$$

Build (vérifié) :
```
$ lake build CollatzProofs.CorrectionRatio
⚠ [3287/3287] Built CollatzProofs.CorrectionRatio (1.8s)
```

Les deux warnings sorry restants sont sur des théorèmes ANTÉRIEURS (toy example ligne 36, `collatz_from_conjecture_395_1` ligne 51), pas sur les 4 nouveaux théorèmes.

## Pourquoi c'est important

1. **Identité exacte machine-vérifiée** : la récurrence multiplicative est rigoureuse, pas juste une heuristique.

2. **Pas une inégalité** : contrairement aux bornes type Σ_n / (3 - Σ_n) (iter 415), c'est une EGALITÉ. La conjecture 395.1 devient

   $$\sup_n \prod_{m \in \text{OddOrbit}(n)} (1 + 1/(3m)) \leq 1.253142$$

3. **Connexion à l'identité Collatz classique** : combinant avec `1 + R(σ) = 2^{ν₂}/(n · 3^{ν₃})` (quand cur(σ) = 1), on obtient :

   $$\frac{2^{\nu_2}}{n \cdot 3^{\nu_3}} = \prod_{i: \text{odd step}} \left(1 + \frac{1}{3 m_i}\right)$$

   Soit : la "déviation log 2 / log 3" est exactement déterminée par les valeurs impaires de l'orbite, sans référence aux ν₂, ν₃ individuels.

## Stratégie de preuve Lean réussie

- `R_ratio_step_even` : cast vers ℤ + `linear_combination -(2 ^ nu2) * hcurZ` après `pow_succ`.
- `R_ratio_step_odd` : `field_simp` + `push_cast` + `ring` après expansion via `collatzSeq_succ` et `T_of_odd`.
- `R_ratio_product` : induction sur t, application des step lemmas selon parité.

## Que cela donne pour Collatz

Conjecture 395.1 (rigoureusement) ⟺ `R_ratio_product` borné sup par 1.253.

Le travail restant : prouver **un borne universelle** sur le produit Π(1 + 1/(3m_i)) sur les orbites Collatz.

Heuristique : log(Π) = Σ log(1+1/(3m_i)) ≤ Σ 1/(3m_i) = Σ_n/3.

Si Σ_n ≤ 0.864, alors R < 1/3 (satisfait Janik's seq_eq_one_of_pow_bound).

Empiriquement Σ_n ≤ 0.69 sur [1, 10⁴].

## Lien Baker

`1 + R(σ) = 2^{ν₂}/(n · 3^{ν₃})` ⟺ `ν₂·log 2 - log n - ν₃·log 3 = log(1+R)`.

C'est exactement la forme linéaire en log que Baker borne ! 

Si `|ν₂·log 2 - log n - ν₃·log 3| ≤ K` (Baker's effective bound), alors |log(1+R)| ≤ K, soit R ≤ e^K - 1 borné.

Donc Conjecture 395.1 **suit** d'une version effective de Baker.

C'est cohérent avec ce que Janik attend de `simultaneous_approx_log2_5_7` (qui est un sorry critique chez lui).

## Total Lean prouvé sans sorry (mise à jour)

Avant cette session : 43+ théorèmes.
Maintenant : 47 (les 4 nouveaux) + 43 = **47+ théorèmes Lean prouvés sans sorry**.

Les 4 nouveaux concernent directement la nouvelle mathématique (identité produit), pas juste la vérification computationnelle.
