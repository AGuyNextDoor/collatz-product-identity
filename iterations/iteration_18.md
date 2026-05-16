# Itération 18 — Résolvante formelle

## Construction

Soit T̂ l'opérateur de translation : (T̂ φ)(n) := φ(T(n)) pour φ : ℕ → ℂ.

Résolvante formelle :
  R(λ) := Σ_{k ≥ 0} λ^k T̂^k = (Id − λ T̂)^{−1}

Appliquée à δ_n (Kronecker en n) :
  R(λ) δ_n (m) = Σ_{k} λ^k 𝟙[T^k(n) = m]

Donc R(λ) δ_n est le « peigne de la trajectoire » de n avec poids λ^k. Conjecture ⇔ R(1) δ_n charge δ_1 d'un poids exactement 1 et tout autre δ_m d'un poids 0 ou 1 pour m sur la trajectoire.

## Pôles de R(λ)

R(λ) a un pôle simple en λ = 1 ssi l'orbite est finie. R(λ) diverge en tout λ ≥ 1 si l'orbite est infinie (apériodique). Donc :

  Conjecture ⇔ pour tout n, R(λ) δ_n a singularité unique en λ = 1, résidu = 1 sur δ_1.

## Le verrou

Pour analyser la structure analytique de R(λ), on regarde l'opérateur T̂ : a-t-il un trou spectral ?

- T̂ agit sur ℓ^∞(ℕ), c'est une isométrie (T̂ permute).
- Son spectre dans ℓ^∞ est le cercle unité tout entier — aucun trou.
- Sur des espaces pondérés ℓ^∞_w(ℕ), le spectre peut être plus restreint, mais le poids w doit respecter la dynamique : w(T(n)) ≤ ρ · w(n) avec ρ < 1. Cela revient à une fonction de Lyapunov (itération 04) — déjà exclu.

## Verdict : ÉCHEC

R(λ) est un objet formel valable mais ne contient *pas plus* d'information que la dynamique elle-même. Son analyse spectrale revient au problème original.

## Prochaine direction

Itération 19 : tentative directe — démonstration **par contradiction** d'une orbite divergente, à partir des contraintes algébriques sur les a_j (itération 02 + 15 combinées, version analytique).