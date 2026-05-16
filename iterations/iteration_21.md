# Itération 21 — Analyse 3-adique (et non plus 2-adique)

## Construction

Jusqu'ici (itération 06) on a étudié T étendu à ℤ_2. Tentons ℤ_3.

T sur ℤ_3 : on doit définir T pour x ∈ ℤ_3.
- x ≡ 0 (mod 2) signifie x ∈ 2ℤ_3 = ℤ_3 (car 2 inversible mod 3). Plus précisément, la parité d'un 3-adique n'est pas définie au sens 3-adique — la parité est un invariant 2-adique.

Donc T ne s'étend pas naturellement à ℤ_3. La dichotomie pair/impair est 2-adique par essence.

## Alternative : analyse mixte 2-adique / 3-adique

On peut considérer ℤ_2 × ℤ_3 et étudier la dynamique conjointe. T agit sur ℤ_2 (par la parity vector map de Lagarias) mais sa relation à ℤ_3 est non locale.

Théorème (immédiat) : pour n ∈ ℕ, v_3(T(n)) = v_3(n) si n pair, et v_3(3n+1) = 0 ≠ v_3(n) en général si n impair. Donc T **diminue** la valuation 3-adique (de toute valeur à 0) sur les impairs. Cela donne :

  v_3(T^k(n)) → 0 après le premier pas impair dans l'orbite.

Mais c'est trivial et ne donne aucune information sur la convergence vers 1.

## Verdict : ÉCHEC

L'analyse 3-adique n'apporte rien — T n'a pas de structure 3-adique cohérente. Les seules valuations p-adiques pertinentes sont p=2 (parité) et p=3 (intervention dans 3n+1), et elles sont **antagonistes** : 2 indique la décroissance, 3 la croissance. Aucune unification analytique.

## Prochaine direction

Itération 22 : courbes elliptiques / théorie d'Iwasawa. Tentative à très haut niveau d'abstraction, sans aucun lien évident avec Syracuse. Très probablement échec sans rien produire d'utile.