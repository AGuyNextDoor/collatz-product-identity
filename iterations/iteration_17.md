# Itération 17 — Équation fonctionnelle pour σ(n) — analytique pur

## Construction (sans aucun calcul numérique)

Notons σ(n) := total stopping time. Récurrence exacte :
- σ(1) = 0
- σ(2n) = 1 + σ(n)
- σ(2n+1) = 1 + σ(6n+4) = 2 + σ(3n+2)        (car 6n+4 = 2(3n+2))

Définissons la série génératrice de Dirichlet
  F(s) := Σ_{n ≥ 1} σ(n) / n^s

Décomposition pairs/impairs :
  F(s) = Σ_{n ≥ 1} σ(2n)/(2n)^s + Σ_{n ≥ 0} σ(2n+1)/(2n+1)^s
       = 2^{−s} Σ_{n ≥ 1} (1 + σ(n))/n^s + Σ_{n ≥ 0} (2 + σ(3n+2))/(2n+1)^s
       = 2^{−s} (ζ(s) + F(s)) + 2 λ(s) + G(s)

où :
- ζ(s) = fonction zêta de Riemann
- λ(s) := Σ_{n ≥ 0} 1/(2n+1)^s = (1 − 2^{−s}) ζ(s)
- G(s) := Σ_{n ≥ 0} σ(3n+2)/(2n+1)^s

Donc :
  (1 − 2^{−s}) F(s) = 2^{−s} ζ(s) + 2 (1 − 2^{−s}) ζ(s) + G(s)
  F(s) = (2^{−s}/(1 − 2^{−s})) ζ(s) + 2 ζ(s) + G(s)/(1 − 2^{−s})

Le problème : **G(s) ne se réduit pas à F(s) ou ζ(s)** par une opération algébrique. C'est une « série de Dirichlet réindexée selon une permutation arithmétique » (n → 3n+2 sur les indices indexés par 2n+1) qui n'a pas d'expression analytique fermée.

## Reformulation

Si on pose la transformation T̂ sur les séries de Dirichlet : (T̂ φ)(s) = Σ_n φ(T(n))/n^s, alors Collatz ⇔ pour tout n, T̂^k δ_n → δ_1. C'est l'opérateur de transfert (itération 10) sous nouvelle forme.

## Verdict : ÉCHEC analytique

(α) L'équation fonctionnelle pour F(s) est **non close** — elle relie F à un objet G non exprimable.

(β) La même obstruction apparaît sous toutes les formes analytiques :
  - Transformée de Mellin : ne se ferme pas par les opérations standard.
  - Série génératrice ordinaire Σ a_n x^n avec a_n = σ(n) : pas d'équation différentielle finie.
  - Transformée de Fourier : Syracuse n'est pas linéaire, donc pas de symbole de Fourier.

(γ) La raison profonde : la **partition pair/impair** détruit toute structure de convolution. Aucun groupe de symétrie unifié n'agit sur la dynamique.

## À retenir

L'analytique pure échoue pour la même raison structurale que toutes les autres approches : la dynamique de Syracuse mélange deux structures arithmétiques (multiplication par 2 et par 3) sans loi de compatibilité analytique. Toutes les techniques d'analyse réelle/complexe supposent une structure conservée — il n'y en a aucune ici.

## Prochaine direction

Itération 18 : tenter la **résolvante symbolique** R(λ, n) := Σ_k λ^k T^k(n)^{−s} comme objet formel et regarder son pôle à λ=1.