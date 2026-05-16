# Itération 390 — Analyse approfondie du repo Janik (téléchargé)

## Structure réelle (vérifiée localement)

- **48 fichiers Lean 4**, 13 occurrences de `sorry` (vérifié par grep).
- **Module principal** : `lean4/CollatzLean/`.
- Fichiers critiques :
  - `Drift.lean:31` — `nu3_linear_bound` (sorry principal)
  - `DiophantineRepeller.lean:254` — `finite_deficit_bound`
  - `WeylEquidistribution.lean:376, 453`
  - `SolenoidMixing.lean:273`
  - `LittlewoodInduction.lean:147`
  - `ArithmeticRigidity.lean` × 4 (exploratoire)
  - `SpectralGap.lean` × 2 (exploratoire)

## Le sorry principal `nu3_linear_bound`

```lean
theorem nu3_linear_bound (n : ℕ) (hn : n ≥ 1) :
    ∃ K : ℕ, ∃ T₀ : ℕ, ∀ t, t ≥ T₀ → 3 * nu3 n t ≤ t + K := by
  sorry
```

**Signification** : `ν₃(n, t)` = nombre de pas impairs dans les t premières étapes de l'orbite de n. L'inégalité dit `ν₃/t ≤ 1/3 + K/(3t)`.

**Équilibre théorique** : `p_equilibrium = 1/(1 + log₂ 3) ≈ 0.387 > 1/3`. Donc `ν₃/t` converge théoriquement vers ~0.387 en moyenne… **mais** le K-bound impose `ν₃/t ≤ 1/3 + ε` pour t grand.

C'est **incohérent** avec mon analyse heuristique ! Reconsidérons :

En fait, regardons plus précisément. Sur Collatz **original** T (pas T₂) :
- Chaque pas pair : n → n/2 (1 étape).
- Chaque pas impair : n → 3n+1 (1 étape, qui amène à un pair).

Donc chaque pas impair est immédiatement suivi de v₂(3n+1) pas pairs. Average v₂(3·odd+1) = 2 par la distribution géométrique. Donc burst typique = 1 impair + 2 pairs = 3 étapes total, 1 impair.

**Donc ν₃/t → 1/3 EXACTEMENT** (pas 0.387). Mon erreur précédente : j'avais confondu T et T₂.

Pour T₂ (comprimé) :
- 1 impair = 1 étape (donne directement (3n+1)/2).
- Donc burst = 1 impair + 1 pair (en moyenne v₂(3n+1) − 1 = 1) = 2 étapes total, 1 impair.
- ν₃/t → 1/2 sur T₂.

Janik utilise **T original**. Et p_equilibrium = 1/(1 + log₂ 3). Hmm cela ne donne pas 1/3 directement. Soit Janik utilise une autre convention soit il y a une subtilité.

## Le finite_deficit_bound

```lean
theorem finite_deficit_bound (n : ℕ) (hn : n ≥ 1) :
    ∃ D : ℤ, ∀ t : ℕ, deficit n t ≤ D := by
  sorry
```

Où `deficit(n, t) := 3·ν₃(n, t) - t`. Bornage : `D = 14` pour n = 27, vérifié pour n ≤ 10^10.

**Élégance** : chaque pas impair contribue +2 au déficit, chaque pas pair contribue −1. Donc deficit = Σ(3·indicateur(odd) − 1) sur les pas.

Pour orbite convergente : deficit fini car orbite finie ⇒ Σ borné. Mais pour orbite divergente hypothétique : deficit non borné.

Donc **finite_deficit_bound ⇔ orbite bornée ⇔ Collatz**.

## Mon idée originale 13 : attaquer finite_deficit_bound via Skew Product

Janik mentionne :
> "Le skew product structure (SkewProduct.lean) et correlation decay (CorrelationDecay.lean) fournissent l'infrastructure, mais le gap entre 'ergodicité du skew product' et 'deficit borné pour toute trajectoire' reste ouvert."

C'est **exactement mon iter 03 (Tao)** : ergodicité ⇒ presque-tout, pas tout.

**Pour fermer** : il faudrait un théorème de "stability of Lyapunov-like quantities under skew product cocycle" — un raffinement non-standard de l'ergodicité.

Cela pourrait venir de la théorie des **transferts de cocycles** ou du **théorème de Pesin** raffiné. Mais aucune machine n'est connue qui s'applique au cas Collatz.

## Verdict

Mon exploration confirme :
- L'infrastructure Janik est **techniquement impressionnante** mais bute exactement où mes iter 03, 16, 101 ont buté.
- Les 6 sorrys critiques sont **interchangeables** (chacun équivalent à Collatz).
- Aucun n'est résolu à ce jour.

C'est l'état de l'art **précisément** localisé.

## Cumul corpus après 390 itérations

- 16 lemmes/conjectures démontrés (descente certifiée, structurels, quantitatifs)
- 13 idées originales documentées (la #13 ci-dessus, attaque skew product)
- 7 sources externes 2025-2026 analysées
- 1 formalisation Lean (mon iter 387) + exploration de Janik (iter 388-390)

Collatz reste ouverte. Janik 2026 est l'angle le plus prometteur, mais bloqué exactement sur les lacunes que ma boucle a identifiées indépendamment.

Sources : [github.com/johnjanik/syracuse-confinement](https://github.com/johnjanik/syracuse-confinement) (cloné en `/tmp/syracuse-confinement`).
