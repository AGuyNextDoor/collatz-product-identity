# Itération 28 — Métrique mixte 2- et 3-adique

## Idée potentiellement originale

Définissons sur ℕ une **métrique mixte** combinant les structures 2- et 3-adiques.

Pour n ∈ ℕ, écrivons n = 2^{v_2(n)} · 3^{v_3(n)} · m avec pgcd(m, 6) = 1. Définissons :

  d_α,β(m, n) := α · 2^{−v_2(m−n)} + β · 3^{−v_3(m−n)}

avec α, β > 0 à ajuster.

## Action de T

Sur n pair : T(n) = n/2. Pour m, m' pairs, m − m' = 2(m/2 − m'/2), donc v_2(T(m) − T(m')) = v_2(m − m') − 1.
Sur n impair : T(n) = 3n+1. Pour m, m' impairs, T(m) − T(m') = 3(m − m'). Donc v_3(T(m) − T(m')) = v_3(m − m') + 1, et v_2(T(m) − T(m')) = v_2(m − m').

Donc :
- pas pair : d_α,β(T(m), T(m')) = 2α · 2^{−v_2(m−m')} + β · 3^{−v_3(m−m')}
- pas impair : d_α,β(T(m), T(m')) = α · 2^{−v_2(m−m')} + (β/3) · 3^{−v_3(m−m')}

Coefficients : pour que T soit contractante, il faudrait :
  (2α, β) < (α, β)  sur pair → impossible (2α > α).
  (α, β/3) < (α, β) sur impair → OK pour α égal et β strictement contractant.

**Asymétrie.** Le pas pair *dilate* d_α,β (× 2 sur la composante 2-adique).
Le pas impair *contracte* d_α,β (÷ 3 sur la composante 3-adique).

## Pondération sur orbite

Sur orbite typique (drift Tao) : E (pas pairs) / J (pas impairs) → log₂ 3. Donc le facteur multiplicatif total sur d après J+E pas est :
  2^E · 3^{−J} = 2^{E − J·log₂ 3}

Si E/J = log₂ 3 exactement : facteur = 1. Si E/J > log₂ 3 : facteur > 1, donc d dilate. Si E/J < log₂ 3 : facteur < 1, contracte.

D'après itération 15, sur orbites convergentes E/J > log₂ 3 strictement, donc d **dilate** systématiquement le long de l'orbite. C'est *l'inverse* d'une contraction.

## Conséquence

Cette métrique mixte mesure essentiellement la **dispersion** de l'orbite, pas sa convergence. Pour qu'elle code la convergence, il faudrait inverser : prendre d̃ = α · 2^{+v_2(m−n)} + β · 3^{+v_3(m−n)} — mais alors d̃ n'est pas une métrique (les nombres très proches en 2-adique seraient infiniment éloignés).

## Tentative de sauvetage : norme exponentielle

Considérons à la place la norme N(n) = n itself (taille réelle) pondérée par un facteur 2- et 3-adique :
  N_α(n) := n · 2^{α v_2(n)} · 3^{−α v_3(n)}

avec α > 0.

Sur pair n = 2m : N_α(2m) = 2m · 2^{α(v_2(m)+1)} · 3^{−α v_3(m)} = 2^{α+1} · m · 2^{α v_2(m)} · 3^{−α v_3(m)} = 2^{α+1} · N_α(m) / m · m
Donc N_α(T(n)) / N_α(n) = N_α(m)/N_α(2m) = (m · 2^{α v_2(m)} 3^{-α v_3(m)})/(2m · 2^{α(v_2(m)+1)} 3^{-α v_3(m)}) = 1/(2 · 2^α) = 2^{-(1+α)}.

Donc sur pair, N_α décroît d'un facteur 2^{1+α}.

Sur impair n : v_2(n) = 0, et T(n) = 3n+1 a v_2(3n+1) ≥ 1 (car 3·impair + 1 = pair). Plus précisément, écrivons n ≡ 1 ou 3 (mod 4) :
  n = 4k+1 : 3n+1 = 12k+4 = 4(3k+1), donc v_2 = 2 + v_2(3k+1).
  n = 4k+3 : 3n+1 = 12k+10 = 2(6k+5), donc v_2 = 1.

Cas n = 4k+3 (≡ 3 mod 4) :
  T(n) = 2(6k+5), v_2(T(n)) = 1, v_3(T(n)) = v_3(6k+5).
  N_α(T(n)) = 2(6k+5) · 2^α · 3^{-α v_3(6k+5)}
  N_α(n) = (4k+3) · 2^0 · 3^{-α v_3(4k+3)} = (4k+3) · 3^{-α v_3(4k+3)} (≈ 4k+3 si pgcd(4k+3, 3)=1)
  Ratio = 2(6k+5) · 2^α · 3^{-α v_3(6k+5)} / ((4k+3) · 3^{-α v_3(4k+3)}) ≈ 3 · 2^α (asymptotiquement)

Pour que la décroissance soit garantie, il faudrait 3 · 2^α < 1, soit α < log₂(1/3) ≈ −1.585. Mais α > 0 par construction.

Donc cette norme **ne donne pas non plus** une contraction.

## Verdict : ÉCHEC

L'idée d'une « métrique mixte 2-3-adique » est élégante mais ne crée pas de contraction. La raison : le facteur multiplicatif 3 sur les impairs domine toute tentative de pondération 2-adique.

## Prochaine direction

Itération 29 : retour à une approche probabiliste mais avec **conditionnement par orbite** — chaque n a une orbite déterministe, mais on peut considérer la "mesure de Cesàro" sur les orbites et chercher un théorème de retour de Poincaré quantifié.