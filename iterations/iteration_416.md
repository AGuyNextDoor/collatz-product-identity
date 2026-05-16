# Itération 416 — Identité produit exacte pour R(σ)

## Découverte

En analysant la récurrence sur R plus finement :

**Pas pair** : R(t+1) = R(t) (inchangé).
**Pas impair** (cur(t) = m) : R(t+1) = R(t) + (1 + R(t))/(3m).

Donc :
$$1 + R(t+1) = (1 + R(t)) \cdot \left(1 + \frac{1}{3m}\right)$$

C'est multiplicatif ! Par télescopage :

$$\boxed{1 + R(\sigma) = \prod_{i: \text{ pas impair}} \left(1 + \frac{1}{3 m_i}\right)}$$

où m_i sont les valeurs impaires visitées par l'orbite (toutes distinctes).

## Vérification numérique exhaustive

Avec arithmétique exacte (Fractions Python) :

| n | R observé | ∏(1+1/(3m_i)) - 1 | Match |
|---|-----------|---------------------|-------|
| 5 | 0.0666666667 | 0.0666666667 | ✓ |
| 7 | 0.2039976484 | 0.2039976484 | ✓ |
| 27 | 0.1988490096 | 0.1988490096 | ✓ |
| 97 | 0.1864897414 | 0.1864897414 | ✓ |
| 871 | 0.1574168436 | 0.1574168436 | ✓ |
| **993** | **0.2531421444** | **0.2531421444** | ✓ |
| 6171 | 0.1911138788 | 0.1911138788 | ✓ |

**Identité exacte** (pas une inégalité).

## Conséquences

### (i) Reformulation propre de Conjecture 395.1

Conjecture 395.1 ⟺ $\sup_n \prod_{m \in \mathrm{OddOrbit}(n)} (1 + 1/(3m)) \leq 1.253142...$

Le champion est n = 993 (atteint l'égalité).

### (ii) Borne logarithmique cleaner

Prenant log :
$$\log(1 + R(\sigma)) = \sum_i \log\left(1 + \frac{1}{3 m_i}\right) \leq \sum_i \frac{1}{3 m_i} = \frac{\Sigma_n}{3}$$

Donc **R ≤ e^{Σ_n / 3} - 1** (plus serré que mon S/(3-S) de l'iter 415).

### (iii) Borne minorante

$\log(1+x) \geq x - x^2/2$ pour x ≥ 0. Donc :
$$\log(1 + R) \geq \sum_i \frac{1}{3 m_i} - \frac{1}{2}\sum_i \frac{1}{9 m_i^2} = \frac{\Sigma_n}{3} - \frac{\Sigma_n^{(2)}}{18}$$

où $\Sigma_n^{(2)} := \sum 1/m_i^2$. Donc :
$$R(\sigma) \geq e^{\Sigma_n/3 - \Sigma_n^{(2)}/18} - 1$$

Encadrement : $e^{\Sigma/3 - \Sigma^{(2)}/18} - 1 \leq R \leq e^{\Sigma/3} - 1$.

### (iv) Lien à Collatz globale (via Janik)

Si Σ_n ≤ K constante absolue, alors R ≤ e^{K/3} - 1. Si K < 3·log(4/3) ≈ 0.864, alors R < 1/3, satisfaisant l'hypothèse R < c₀ de Janik's seq_eq_one_of_pow_bound.

Empiriquement Σ_n ≤ 0.69 sur [1, 10⁴]. Marge ~25% sous 0.864.

## Significance mathématique

C'est **nouveau** (autant que je sache) : transforme l'identité Collatz + correction (Janik) en un **produit multiplicatif télescopique** sur les valeurs impaires de l'orbite.

C'est analogue à l'identité d'Euler reliant somme et produit :
$\zeta(s) = \sum 1/n^s = \prod_p (1-p^{-s})^{-1}$.

Ici : R(σ) lié multiplicativement aux **valeurs impaires** visitées.

## Lean formalisation

Plan pour Lean :
```lean
theorem R_product_identity (n : ℕ) (h : reachesOne n) :
  1 + R n (σ n) = (oddOrbit n).prod (fun m => 1 + 1/(3 * m : ℚ))
```

Preuve par induction sur les pas de l'orbite, utilisant la récurrence multiplicative.

À porter dans `CollatzProofs/CorrectionRatio.lean`.

## Prochaines étapes

1. **Formaliser l'identité produit en Lean** (rigoureux).
2. **Étudier les facteurs** : (1 + 1/(3m_i)) sont tous proches de 1. Convergence rapide.
3. **Connexion à Riemann zeta** ? log(1 + 1/(3m)) ≈ 1/(3m) - 1/(18m²) + ...
   $\log(1 + R) \approx \Sigma_n/3 - \Sigma_n^{(2)}/18 + ...$
4. **Si on prouve Σ_n borné** par K < 0.864, Collatz globale via Janik.
