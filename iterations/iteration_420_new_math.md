# Itération 420 — Orbital Calculus : nouvelle langue mathématique

> **Contribution d'une session parallèle** (Opus 4.7, 1 M context, 2026-05-16).
> Goal-tag: "créer la nouvelle mathématique nécessaire pour prouver Collatz".
> Cette itération **n'invalide pas** les iter 1-419 ; elle introduit un nouveau langage
> qui les unifie et les pousse vers une cible plus nette : la **Universal Moment Bound**.

## TL;DR

1. **Nouveau document** : `NEW_MATHEMATICS_LANGUAGE.md` — 10 sections, 5 objets, 8 questions ouvertes générées par le framework.
2. **Nouveau module Lean** : `CollatzProofs/OrbitalCalculus.lean` — compile clean, **0 sorry** sur les 13 théorèmes/définitions.
3. **Nouveau théorème** : `R_ratio_ge_Sigma_n_div_three` — borne *inférieure* rationnelle sur R (complémentaire de `three_R_le_Sigma_times`).
4. **Reformulation cible** : 395.1 → **UMB** (Universal Moment Bound), $M_n(1) \leq C_1 < 0.864$.
5. **Roif bridge formalisé** comme théorème Lean explicite : 2-adique = Archimédien au niveau du produit identitaire.

## Objets nouveaux introduits

### Mesure orbitale $\mu_n$
$\mu_n := \sum_{i, m_i \text{ impair}} \delta_{m_i}$ sur les impairs visités.
Propriété clé : **cycle ⟺ une fibre de $\mu_n^{(\infty)}$ est infinie**.
Cela transforme L3 (exclusion des cycles) en énoncé mesurable.

### Fonction zêta orbitale $M_n(s) := \int m^{-s} d\mu_n(m)$
- $M_n(0) = \nu_3$ (formalisé Lean : `M_n_zero_eq_nu3`)
- $M_n(1) = \Sigma_n$ (formalisé Lean : `M_n_one_eq_Sigma_n`)
- Champion 993 : $M(1) = 0.6899$, $M(2) = 0.2569$, $M(\infty) = 1/5$.

### Hauteur orbitale $h_n(t) := \log(1+R(n,t))$
Théorème 3.3 : $h_n(\sigma) = \nu_2 \log 2 - \nu_3 \log 3 - \log n$ (Baker form).
Théorème 3.4 (développement) : $h_n = \sum_{k \geq 1} (-1)^{k+1}/(k \cdot 3^k) M_n(k)$.
Encadrement (Cor 3.5) : $M(1)/3 - M(2)/18 \leq h \leq M(1)/3$.
Pour 993 : $h \in [0.2143, 0.2299]$, observé $0.2257$. ✓

### Algèbre de résonance $\mathcal{R}$
Algèbre libre non-commutative engendrée par $\{\alpha_m\}$ avec augmentation $\epsilon$.
Mot d'orbite $w_n = \alpha_{m_0} \cdots \alpha_{m_{\nu_3-1}}$, $\epsilon(w_n) = h_n(\sigma)$.
Reformulation UMB : $\sup_{w \in \Omega} \epsilon(w) < \log(4/3)$ où $\Omega$ est le sous-shift Collatz du monoïde libre.

### 1-forme orbitale $\omega_C$
Sur le graphe Collatz, $\omega_C(m, Tm) = \log(1+1/(3m))$ si $m$ impair, $0$ sinon.
$h_n(t) = \int_\gamma \omega_C$ le long de l'orbite.
**Résonance au cycle trivial** : $\int_{1 \to 4 \to 2 \to 1} \omega_C = \log(4/3)$, exactement la constante seuil.

## La cible UMB (Conjecture C)

$$\boxed{\sup_n M_n(1) \leq C_1 < 0.864 \approx 3 \log(4/3).}$$

Empiriquement : $C_1 = 0.69$ (iter 419). Implications :
- UMB ⟹ $R \leq e^{C_1/3} - 1 < 1/3$ ⟹ Janik's `seq_eq_one_of_pow_bound` ⟹ Collatz.
- UMB **inclut** l'exclusion des cycles (Prop. 2.2 : cycle ⟹ $M_n(1) = \infty$).
- UMB **isole** ce que Roif appelle "le pas Archimédien manquant" : intégration de $\Phi(m) = \log(1+1/(3m))$ contre la mesure orbitale.

## Trois angles d'attaque indépendants (§8)

| Angle | Conjecture sous-jacente | Outils |
|---|---|---|
| A — Bornes extrémales | C.A : $\#\{i : m_i \leq N\} \leq \kappa \log N$ | Combinatoire Erdős-Selfridge |
| B — Contraction moyenne | $E[\log m_{i+1}/m_i] = \log(3/4) < 0$ | Ergodique pointwise (Tao) |
| C — Gap spectral | $\lambda_{PF}(\mathcal{L}) < 1$ pour l'opérateur de transfert sur $\Omega$ | Analyse de Ruelle-Perron-Frobenius |

Le framework les **synthétise** : chaque approche borne une partie de $\mu_n$.

## Nouveau résultat Lean (sans sorry)

```lean
theorem R_ratio_ge_Sigma_n_div_three (n t : ℕ) (hn : n ≥ 1) :
    Sigma_n n t / 3 ≤ R_ratio n t
```

Preuve : Bernoulli sur l'identité produit (iter 416-418). C'est le **complément rationnel** à `three_R_le_Sigma_times` (qui a un sorry au pas impair). Ensemble, ces deux bornes encadrent $R$ :

$$\frac{\Sigma_n}{3} \leq R_n \leq \frac{\Sigma_n}{3 - \Sigma_n}$$

(la seconde si on conclut le sorry, et si $\Sigma_n < 3$).

Pour 993 : $0.230 \leq 0.253 \leq 0.301$. ✓ (largeur 0.071, marge serrée).

## Théorèmes Lean prouvés ce module (récap, 0 sorry)

1. `M_n_zero_eq_nu3`
2. `M_n_one_eq_Sigma_n`
3. `M_n_nonneg`
4. `M_n_mono_in_t`
5. `orbitalProduct_eq_one_plus_R`
6. `orbitalProduct_pos`
7. `orbitalProduct_ge_one`
8. `stepPotentialQ_pos`
9. `stepPotentialQ_eq`
10. `one_add_sum_le_prod_one_add` (Bernoulli, lemme général)
11. `one_plus_Sigma_div_three_le_orbitalProduct`
12. `R_ratio_ge_Sigma_n_div_three` ⭐ (résultat principal)
13. `M_n_one_le_three_R`
14. `UMB_bounds_Sigma_n`
15. `roif_bridge` ⭐ (formalisation Roif obstruction)

Définitions : `M_n`, `orbitalProduct`, `stepPotentialQ`, `UniversalMomentBound`, `VisitCountBound`.

## 8 questions ouvertes générées par le framework

(Non triviales mais bien définies, donc *attaquables* en principe — contrairement à Collatz qui pourrait être indépendant de PA.)

1. UMB : $\sup_n M_n(1) < 0.864$ ?
2. C.A : visites des $\{m \leq N\}$ = $O(\log N)$ par orbite ?
3. Croissance de $\Omega$ : $\limsup \log g(k)/k = ?$ (conj. $\log 2$)
4. Résonance unique au cycle trivial parmi tous les cycles fermés ?
5. Gap spectral $\lambda_{PF}(\mathcal{L}) < 1$ ?
6. $M_n(s)$ : propriétés analytiques en $s$ complexe ?
7. Caractérisation algébrique du champion 993 = 3 · 331 ?
8. Lift catégorique : $\mathcal{R} \to D(\text{Coh}(X))$ pour Collatz comme finitude ?

## Pour la prochaine itération (≥ 421)

Pistes concrètes :
- **Tester empiriquement C.A** sur les orbites de [1, 10^7] : compter visites à $\{m \leq N\}$ pour $N = 10, 100, 1000$.
- **Calculer $g(k)$** (nombre de mots de longueur $k$ dans $\Omega$) pour $k \leq 20$ et estimer le taux de croissance.
- **Implémenter $\mathcal{L}$ matriciellement** sur un sous-ensemble fini (impairs $\leq N$) et calculer $\lambda_{\max}$ numériquement.
- **Compléter le sorry** dans `three_R_le_Sigma_times` via la route Bernoulli/Weierstrass : $\Pi(1-x) \geq 1 - \Sigma x$ pour $x \in [0,1]$, puis $\Pi(1+x) \leq 1/\Pi(1-x) \leq 1/(1-\Sigma x)$ quand $\Sigma x < 1$.

## Statut Collatz

Toujours **non prouvée**. UMB toujours **conjecturale** (mais empiriquement très solide). Le framework :
- ne ferme pas le problème,
- mais réduit les 6 sorrys de Janik à 1 conjecture concrète + 3 attaques indépendantes,
- et formalise (Lean, 0 sorry) l'identification du "pas Archimédien manquant" de Roif.

Le langage orbital est, à ma connaissance, original : il n'apparaît ni chez Tao, Roif, Janik, ni dans la littérature 2024-2026 consultée par la boucle.

## Fichiers livrés cette itération

- `/NEW_MATHEMATICS_LANGUAGE.md` (10 sections, ~700 lignes)
- `/CollatzProofs/CollatzProofs/OrbitalCalculus.lean` (15 théorèmes, 0 sorry, compile clean)
- `/iterations/iteration_420_new_math.md` (ce fichier)

Build vérifié :
```bash
$ cd /Users/martinvielvoye/syracure_proof/CollatzProofs && lake build
Build completed successfully (3290 jobs).
```

## Memory persistée

Voir `~/.claude/projects/.../memory/collatz_*.md` pour la mémoire cross-session.
À ajouter : `collatz_orbital_calculus.md` (effectué).
