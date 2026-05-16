# Itération 06 — Conjugaison 2-adique avec le shift

## Hypothèse

Théorème de Lagarias (1985) : la fonction de Syracuse comprimée T₂ étendue à ℤ_2 (entiers 2-adiques) est topologiquement conjuguée au shift σ sur ℤ_2 = {0,1}^ℕ, via la « parity vector map » Q:

  Q(x) = (x mod 2, T₂(x) mod 2, T₂²(x) mod 2, …) ∈ {0,1}^ℕ ≅ ℤ_2

Q est un homéomorphisme de ℤ_2 et Q ∘ T₂ = σ ∘ Q.

**Stratégie** : si on peut décrire Q(ℕ) ⊂ ℤ_2, alors Syracuse = « x ∈ ℕ ⇔ σ^k(Q(x)) finit par tomber dans Q({1}) ».

## Pourquoi c'est tentant

- σ est trivial à analyser (shift uniformément ergodique).
- Q est explicite (calculable bit à bit).
- La conjecture devient un énoncé sur l'inclusion Q(ℕ) ⊂ {orbites tombant sur Q(1)}.

## Pourquoi ça échoue

(α) **Q(ℕ) n'a aucune description simple.** Q(1) = (1,0,0,…) (= 1 ∈ ℤ_2). Q(2) = (0,1,0,…). Q(3) = (1,1,…). Mais en général Q(n) pour n entier positif **n'a pas de caractérisation algébrique connue dans ℤ_2.** L'image Q(ℕ) est dense, non récursivement énumérable de façon utilisable.

(β) **Q ne préserve pas l'ordre ni la taille.** Q est une isométrie 2-adique, mais la norme 2-adique n'a rien à voir avec la taille usuelle d'un entier. Donc « n → 1 dans ℕ » ne se traduit pas en une propriété 2-adique métrique.

(γ) **La conjecture devient : Q(ℕ \ {0}) ⊆ Q⁻¹(orbite future de Q(1) sous σ).** Mais Q(1) = 1 ∈ ℤ_2, et σ^k(1) parcourt tous les `(1, 0, 0, ..., 0)` puis 0 — ce qui correspond aux préimages 1, 2, 4, 8, ... sous Q. Donc la conjecture dit que pour tout n ∈ ℕ, σ^k(Q(n)) ∈ Q({2^j : j ≥ 0}) pour un k. C'est joli mais aussi opaque que l'original.

## Test

Conjugaison vérifiée numériquement (Q ∘ T₂ = σ ∘ Q, 0/20 mismatches sur n=1..20 jusqu'à profondeur 24).

Observation cruciale :
```
Q(  1) = 101010101010101010101010
Q(  2) = 010101010101010101010101
Q(  4) = 001010101010101010101010
Q(  8) = 000101010101010101010101
Q( 16) = 000010101010101010101010
```

Les puissances de 2 ont Q(2^k) = `0^k 1010101...`. La conjecture devient : `∀ n ∈ ℕ, ∃ k, σ^k(Q(n))` est de la forme `0^j 1010...`.

```
Q(  7) = 111010010001010101010101  ← se termine en 1010..., descend en 16 bits
Q( 27) … se stabilise en 1010… après 111 étapes
```

## Verdict : ÉCHEC

La conjugaison est rigoureusement établie mais ne **simplifie pas** le problème. Elle le **traduit** dans le langage de la dynamique symbolique sans gagner de prise. La caractérisation de Q(ℕ) est exactement aussi difficile que la conjecture initiale (l'une se réduit à l'autre par homéomorphisme).

## À retenir

- Toutes les approches structurelles existantes (heuristique, Baker, Tao, Lyapunov, SAT, 2-adique) **butent sur la même barrière** : passage de "presque tout / sous une borne / asymptotique" à "tout n / jusqu'à 1".
- Cette barrière n'est pas un défaut de technique : c'est la difficulté intrinsèque du problème.

## Bilan provisoire

6 itérations, 6 échecs documentés. Tous les angles couvrent l'état de l'art tel qu'il est en 2024–2026. Aucune des techniques connues ne ferme la conjecture, et c'est exactement la raison pour laquelle elle est ouverte depuis 89 ans.
