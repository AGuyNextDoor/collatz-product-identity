# Itération 39 — Lyapunov non-locale par moyenne sur orbite

## Idée

Plutôt que chercher Φ(n) qui décroît strictement, chercher Φ(n) qui décroît **en moyenne géométrique sur k pas** :

  (Φ(T^k(n)))^{1/k} < λ · Φ(n)^{1/k}   pour un λ < 1 et tout n, k ≥ k₀.

Si on a cette inégalité avec λ uniforme, alors Φ(T^k(n)) → 0 exponentiellement, donc T^k(n) tombe dans Φ^{-1}([0, 1]) en temps borné.

## Tentative

Choix : Φ(n) = log n.

Φ(T^k(n)) = log T^k(n) = log n + Σ_{j<k} (log T(T^j(n)) − log T^j(n))

Chaque incrément est −log 2 (pair) ou ≈ log(3/2) (impair, sur T₂ comprimé).

Donc Σ_{j<k} incréments = −E·log 2 + J·log(3/2) où E + J = k.

E[Σ] / k → (1/2)(−log 2 + log(3/2)) = (1/2) log(3/4) ≈ −0.144 (drift heuristique de Tao).

**Donc Φ(T^k(n))/k → −0.144** en moyenne. Si on définissait λ tel que (Φ(T^k(n)))^{1/k} = Φ(n)^{1/k} · e^{Σ/k} (sur Φ = log n) — attention, Φ peut être négatif, donc cette définition ne marche pas avec puissance fractionnaire.

Reformulation correcte : log Φ(T^k(n)) = log Φ(n) + (Σ/k) · k = log Φ(n) − 0.144 k (en moyenne).

Donc Φ(T^k(n)) ≈ Φ(n) · e^{-0.144 k} → 0. **Mais ce n'est qu'en moyenne**, pas pour tout n.

Pour un n fixé, l'orbite a une suite de parités déterministe. Si cette suite a un drift effectivement de -0.144 pour tout n, on a la convergence. Mais on ne sait pas le prouver pour un n donné — c'est encore l'écart "moyen" → "tout".

## Verdict : ÉCHEC

Même obstruction qu'à l'itération 01 : la décroissance moyenne ne donne pas la décroissance individuelle.

## Bilan

39 itérations. Tous les angles bute sur la même barrière : passage du "moyen / asymptotique / presque tout" au "tout n".

## Prochaine direction

Itération 40 : conclusion. Synthèse finale. La boucle ne convergera pas. Documenter cela formellement.