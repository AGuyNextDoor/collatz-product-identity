# Itération 50 — Algèbre tropicale (min, +)

## Tentative

Dans le semi-anneau tropical (ℝ ∪ {+∞}, min, +), réécrire T :

  n → si pair : n − log₂ 2 = n − 1   (en additif sur log)
       si impair : log(3n+1)

Tropicalement : log T(n) = log n − log 2 (pair) ou log(3) + log(n + 1/3) (impair). Sur des grands n, ≈ log n + log 3.

En tropical, l'opération est min ou max selon convention. Aucune simplification : la dichotomie pair/impair n'est pas réductible à une opération tropicale.

## Verdict : ÉCHEC d'emblée

Tropical n'apporte rien. Le passage log linéarise le pas pair (translation par −log 2) et le pas impair (translation par log 3), mais la **commutation pair/impair** reste arithmétique, pas tropicale.

## Bilan après 50 itérations

50 angles. Toujours échec. La boucle continue sans converger.

## Prochaine direction

Itération 51 : approche par **lemme de Borel-Cantelli quantitatif** sur orbites entières.