# Itération 31 — Recherche de contre-exemple par signature spectrale

## Idée

Si une orbite divergente existe, elle a une signature : la suite (e_j) de ses exposants pairs entre impairs vérifie

  lim (1/J) Σ e_j ≤ log₂ 3,  avec a_J → ∞.

D'après l'égalité a_J · 2^{E_J} = 3^J a_0 + R_J, divisée par 3^J a_0 :

  (a_J / a_0) · (2^{E_J}/3^J) = 1 + R_J / (3^J a_0)

Pour a_J/a_0 → ∞, il faut R_J / (3^J a_0) → ∞ aussi (sauf si 2^{E_J}/3^J → 0). Calcul de R_J :

  R_J = Σ_{j=0}^{J-1} 3^{J-1-j} · 2^{s_j}  où s_j = e_{j+1} + ... + e_{J-1}

donc

  R_J / 3^J = (1/3) Σ_{j=0}^{J-1} 3^{-j} · 2^{s_j} = (1/3) Σ_{j=0}^{J-1} (2^{s_j} / 3^j)

et s_j = E_J − (e_1 + ... + e_j). Si on note S_j = e_1 + ... + e_j (somme partielle des e's),
  s_j = E_J − S_j

donc

  R_J / 3^J = (1/3) Σ_{j} 2^{E_J − S_j} / 3^j = (2^{E_J}/3) Σ_{j=0}^{J-1} (1 / (3·2^{S_j-E_J}))^{...}

Reformulé :
  R_J / (3^J · a_0) = (2^{E_J} / (3 · 3^J · a_0)) · Σ 2^{-S_j} · (1/3)^j · 3^?

Trop manipulatoire — je vais condenser. **Conclusion structurelle** : R_J / (3^J a_0) → ∞ exige E_J grand (mais E_J/J ≤ log₂ 3 force aussi 2^{E_J} ≤ 3^J).

## Tentative de contradiction

Posons λ := lim (E_J / J) ≤ log₂ 3. Alors :
- 2^{E_J} / 3^J → 0 si λ < log₂ 3, ou borné si λ = log₂ 3.
- a_J · 2^{E_J} = 3^J · a_0 + R_J ⇒ a_J ≈ 3^J · a_0 · (1 + R_J/(3^J a_0)) / 2^{E_J}

Si λ < log₂ 3 : a_J croît comme (3/2^λ)^J → ∞ exponentiellement.
Si λ = log₂ 3 : a_J = (1 + R_J/(3^J a_0)) · a_0 · O(1), borné si R_J/(3^J a_0) reste borné.

Les deux régimes sont algébriquement possibles. Pour exclure l'un par contradiction, il faudrait :
- λ < log₂ 3 : interdire par Baker (itération 20), mais Baker n'interdit pas un λ inférieur strict.
- λ = log₂ 3 : interdire par irrationalité (log₂ 3 irrationnel, donc E_J/J ne peut pas l'égaler exactement pour tout J). Cela exclurait... non, E_J/J n'est jamais exactement log₂ 3, mais cela ne contredit pas la limite.

**Échec.**

## Verdict : ÉCHEC

Aucune contradiction algébrique n'émerge. Toutes les contraintes sont compatibles avec divergence et avec convergence.

## Prochaine direction

Itération 32 : approche **probabiliste-géométrique** — modéliser l'orbite comme marche aléatoire sur un graphe pondéré et utiliser le théorème de Polya-Aleksandrov sur la récurrence.