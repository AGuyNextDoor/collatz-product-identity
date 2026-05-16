# Itération 45 — Modèle de spin Syracuse

## Tentative

Définir un modèle d'Ising généralisé :
- Sites : ℕ (1D).
- Spins σ_i ∈ {0, 1} (parité du i-ième élément de l'orbite).
- Hamiltonien : H = − Σ_i J(σ_i, σ_{i+1}) avec J reflétant la transition Syracuse.

Si la fonction de partition Z(β) admet un pôle en β = β_c, on aurait une transition de phase — interprétable comme "tous les états → état fondamental = orbite trivialement convergente".

## Analyse

Le hamiltonien doit refléter T :
- σ_i pair (0) → σ_{i+1} = parité(σ_i / 2), libre.
- σ_i impair (1) → σ_{i+1} = parité(3 σ_i + 1) = 0 (toujours pair après impair).

Donc la transition (1 → 1) est interdite : la séquence de parités n'a jamais deux impairs consécutifs (sur T non comprimé). Cela donne un **hard-core lattice gas** sur les "1" (interdiction des paires).

La fonction de partition de ce modèle est calculable :
  Z(β) = matrix transfer eigenvalue^N

Eigenvalues : matrice de transfer T = [[1, x], [1, 0]] (autorisé : 00, 01, 10 ; interdit : 11), où x = e^{−β J_{01}} si on pondère 0 par 1 et 1 par x.

λ = (1 + √(1 + 4x))/2.

Pas de transition de phase pour x > 0 (la matrice est positive et primitive, pas de symétrie brisée).

## Verdict : ÉCHEC

Le modèle d'Ising contraint correspondant à Syracuse n'a pas de transition de phase. Donc l'analogie physique statistique ne donne pas d'information sur la convergence.

## Bilan

45 itérations. Toutes en échec.

## Prochaine direction

Itération 46 : approche **algorithmique** — chercher un certificat de convergence calculable par induction transfinie sur ε₀.