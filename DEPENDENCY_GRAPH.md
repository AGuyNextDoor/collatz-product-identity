# Graphe de Dépendances — 401 Itérations

## Vue d'ensemble (Mermaid)

```mermaid
graph TD
    Collatz["**COLLATZ CONJECTURE**<br/>∀ n ∈ ℕ*, ∃ k, T^k(n) = 1"]
    
    %% 3 lacunes universelles
    L1["L1: Équipartition<br/>déterministe parités"]
    L2["L2: LGN pointwise<br/>sur chaque orbite"]
    L3["L3: Pas de cycles<br/>non triviaux"]
    
    Collatz --> L1
    Collatz --> L2
    Collatz --> L3
    
    %% Itérations classiques
    Iter01["Iter 01: Drift log moyen"] -.-> L1
    Iter02["Iter 02: Baker cycles"] -.-> L3
    Iter03["Iter 03: Tao 2019 densité log 1"] -.-> L1
    Iter04["Iter 04: Lyapunov local"] -.-> L1
    Iter15["Iter 15: Rigidité E/J"] -.-> L1
    
    %% Symbolic descent
    Iter226["Iter 226: Symbolic descent k=14<br/>95.5%"] --> Iter227
    Iter227["Iter 227: k=18, 97.14%"] --> Iter230
    Iter230["Iter 230: k=22, théorème conjoint"] --> Iter232
    Iter232["Iter 232: k=28, 98.69%"] --> Iter236
    Iter236["Iter 236: k=30, 98.81%"]
    
    %% Lemmes structurels
    Iter229["Iter 229: Récalcitrants impairs"] --> Iter231
    Iter231["Iter 231: ⊂ {3,7} mod 8<br/>réduit à 25% de ℕ"] --> Iter233
    Iter233["Iter 233: ⊂ {7,11,15} mod 16<br/>réduit à 18.75%"]
    Iter234["Iter 234: Mersenne<br/>T₂^k(2^k-1) = 3^k-1"]
    
    %% Méthodologie AI
    Iter228["Iter 228: Méthodologie<br/>AlphaProof/Aletheia"] --> Iter226
    Iter228 --> Iter387
    Iter387["Iter 387: Lean partiel<br/>6 lemmes triviaux"]
    
    %% Recherche web
    Iter369["Iter 369: Lasota-Yorke<br/>Preprints 202511"] -.-> Collatz
    Iter373["Iter 373: Near-conjugacy<br/>arXiv 2601.04289"] -.-> L1
    Iter376["Iter 376: Roif obstruction<br/>2-adique insuffisant"] -.-> Collatz
    Iter377["Iter 377: 1-bit mixing<br/>arXiv 2603.25753"] -.-> L1
    Iter386["Iter 386: F_p[x] prouvé"]
    Iter388["Iter 388: Janik 12947 lignes<br/>6 sorrys critiques"]
    Iter390["Iter 390: Analyse repo Janik"]
    
    %% Mes idées originales
    Iter370["Iter 370: Adjoint U_T U_T*"]
    Iter371["Iter 371: Norme algébrique F₂"]
    Iter372["Iter 372: Invariant topologique"]
    Iter375["Iter 375: Eq. cohomologique<br/>δ - δ∘T = ε"]
    Iter378["Iter 378: Bridge 2-adic↔Archimédien<br/>grandes déviations"]
    Iter392["Iter 392: Correction ratio R(t)"]
    Iter394["Iter 394: R ≤ 0.253 ?"]
    Iter395["Iter 395: ⭐ Conjecture 395.1<br/>R ≤ 0.253 sur 10^7"]
    Iter396["Iter 396: Lien Baker/Rhin"]
    Iter397["Iter 397: Différentiation Janik"]
    Iter399["Iter 399: Pire exposant 2.77"]
    Iter401["Iter 401: r(t) ↔ R(t)"]
    
    Iter392 --> Iter394
    Iter394 --> Iter395
    Iter395 --> Iter396
    Iter395 --> Iter397
    Iter395 --> Iter401
    Iter395 -.->|"si prouvée +<br/>Janik Lean"| Collatz
    
    %% Sorrys Janik
    JNu3["Janik: nu3_linear_bound<br/>(sorry critique)"]
    JDef["Janik: finite_deficit_bound<br/>(sorry critique)"]
    JWeyl["Janik: cellSeqNu2_equidistributed<br/>(sorry critique)"]
    JLitt["Janik: simultaneous_approx_log2_5_7<br/>(sorry critique)"]
    
    JNu3 -.-> L1
    JDef -.-> L1
    JWeyl -.-> L1
    JLitt -.-> L3
    
    Iter395 -.->|"⇔"| JNu3
    Iter396 -.->|"⇔"| JLitt
    
    %% Conjectures quantitatives
    Iter384["Iter 384: σ(n) ≤ 30 log₂(n)"]
    Iter384 --> Iter395
    
    style Collatz fill:#f99,stroke:#900,stroke-width:3px
    style Iter395 fill:#9f9,stroke:#090,stroke-width:2px
    style Iter388 fill:#9f9,stroke:#090,stroke-width:2px
    style L1 fill:#fc9,stroke:#960,stroke-width:2px
    style L2 fill:#fc9,stroke:#960,stroke-width:2px
    style L3 fill:#fc9,stroke:#960,stroke-width:2px
```

## Chemins critiques

### Chemin A (le plus prometteur — via 395.1)

```
Conjecture 395.1 (R ≤ 0.253 universel)
    ↓ [via Janik's seq_eq_one_of_pow_bound, déjà prouvé en Lean]
nu3_linear_bound (sorry critique de Janik)
    ↓ [via Janik's reaches_one_of_linear_drift, déjà prouvé]
collatz_conjecture
```

**Restant à prouver** : Conjecture 395.1 (1 énoncé précis, empiriquement très solide).

### Chemin B (via Janik direct)

```
Soit ∃ K, ∀ t ≥ T₀, 3·ν₃(n,t) ≤ t + K
    ↓
Walk drift linéaire
    ↓ [Janik prouvé]
Collatz
```

**Restant à prouver** : 1 des 6 sorrys critiques de Janik.

### Chemin C (via Baker effectif)

```
Baker effectif fort : |2^E - 3^J · n| ≥ explicite
    ↓
Conjecture 395.1
    ↓ [Chemin A]
Collatz
```

**Restant à prouver** : Baker à exposant strictement plus fort que Laurent-Mignotte-Nesterenko.

## Convergence des angles

| Cluster | Itérations | Conclusion |
|---------|-----------|------------|
| Probabiliste / Ergodique | 1, 3, 10, 11, 16, 29, 32, 51-54 | Échec : presque-tout ≠ tout |
| Algébrique / Invariant | 4, 7, 22, 25-28, 33-35, 42-49 | Échec : pas de structure conservée |
| Diophantien / Baker | 2, 15, 19, 20, 55, 396 | Échec : exposant Baker insuffisant |
| Analytique / Fonctionnel | 8, 17, 18, 24, 41 | Échec : équations non closes |
| Logique / Méta | 13, 30, 389 | Possible indépendance PA |
| **Symbolique / Computationnel** | **226-240, 384** | **✅ Succès partiel (98.81%)** |
| **Lean / Formel** | **242, 387, 388-391** | **✅ Convergence Janik** |
| **Conjecture 395.1** | **392-401** | **✅ Originale, empirique solide** |

## Itérations productives vs stagnantes

| Phase | Itérations | Productivité |
|-------|-----------|--------------|
| Exploration classique | 1-66 | Couverture théorique exhaustive |
| Bundle exotique | 67-200 | Saturation, peu de gain |
| Stagnation forcée | 201-368 | Hook artifact, peu de contenu |
| **Renaissance créative** | **369-401** | **3 papiers récents + 4 idées originales** |

Les itérations vraiment importantes : **1-50, 226-240, 369-401** (~100 itérations productives).

## Visualisation des conjectures équivalentes à Collatz

```
        ┌─────────────────┐
        │ Collatz pour n  │
        └────────┬────────┘
                 │ ⇔
    ┌────────────┼────────────┐
    │            │            │
    ▼            ▼            ▼
σ(n) < ∞     R(n,t) borné  K-bound
            (Conj 395.1)    (Janik)
    │            │            │
    └─── ⇔ ──────┴── ⇔ ───────┘
    
Toutes ces formulations sont équivalentes pour un n donné.
La conjecture globale ∀n exige uniformité.
```
