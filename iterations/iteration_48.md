# Itération 48 — Théorie homotopique des types (HoTT)

## Tentative

Encoder Collatz dans HoTT : pour chaque n, le type Collatz(n) := Σ (k : ℕ), T^k(n) = 1. La conjecture devient « ∀ n, est-il vrai que Collatz(n) est habité ? ».

Univalence et fibrations : Collatz se fait-elle voir comme un fibrant sur ℕ avec fibre contractile ?

## Analyse

HoTT capture la topologie des espaces de types, pas l'arithmétique. Encoder Collatz en HoTT donne une re-expression formelle équivalente, exécutable dans Lean/Coq, **mais cela ne fournit pas une preuve** — juste un encodage.

Pour avoir une preuve constructive (= type habité), il faudrait fournir, pour chaque n, un k explicite et une preuve T^k(n) = 1. Cela suppose Collatz vraie et oblige à fournir k(n) — calculable mais non borné en n par une fonction connue.

## Verdict : ÉCHEC

HoTT est un outil de **formalisation**, pas de **démonstration**. Encoder le problème ne le résout pas.

## Prochaine direction

Itération 49 : tentative **topos** — Syracuse comme dynamique dans un topos élémentaire.