# Itération 29 — Théorème de retour de Poincaré quantifié

## Idée

Théorème de Poincaré : pour un système dynamique préservant une mesure de probabilité μ sur un espace mesuré (X, μ), presque tout point revient arbitrairement près de son point de départ une infinité de fois.

Application à Syracuse : si on trouve une mesure de probabilité μ sur ℕ (ou un quotient compact de ℕ) telle que T préserve μ, alors μ-presque-tout n revient près de lui-même.

## Analyse

T : ℕ → ℕ a **plusieurs préimages** par point (un pair en a 2, un impair en a 1 ou 2). Donc T n'est pas inversible et n'a pas de mesure invariante au sens strict.

**Mais** : on peut chercher une mesure σ-finie μ telle que μ ∘ T^{-1} = μ (mesure invariante sous l'image inverse).

Une telle mesure existe : la mesure uniforme normalisée sur l'arbre des préimages de 1 (sous hypothèse Collatz). Mais comme cette mesure dépend de la conjecture, c'est circulaire.

**Alternative** : projeter T sur un quotient compact. Le quotient naturel est ℤ_2 (par la conjugaison Q de Lagarias, itération 06). Sur ℤ_2, T est conjuguée au shift σ qui *préserve* la mesure de Haar.

Théorème de Poincaré pour σ sur ℤ_2 : pour Haar-presque-tout x ∈ ℤ_2, σ^k(x) revient arbitrairement près de x.

Traduit via Q : pour Haar-presque-tout x, T₂^k(x) (étendu sur ℤ_2) revient arbitrairement près de x dans la métrique 2-adique. Mais "près en 2-adique" ne signifie pas "près en taille". Donc cela ne donne pas l'arrêt.

## Verdict : ÉCHEC

Poincaré sur ℤ_2 donne récurrence 2-adique (= séquence de parités revient à un préfixe donné), pas convergence numérique. C'est le même problème qu'aux itérations 03, 06, 16.

## Bilan après 29 itérations

29 angles distincts. Tous échouent. Récapitulatif des barrières :
- Probabiliste / ergodique → ne capture pas les orbites individuelles.
- Algébrique / diophantienne → réduit à des conjectures plus profondes (Lang).
- Analytique / fonctionnelle → équations fonctionnelles non closes.
- Dynamique / symbolique → conjugaison sans gain.
- Combinatoire / SAT → réduction à problèmes ouverts.
- Logique → potentielle indépendance de PA.
- Topologique / catégorique → pas de structure.
- Métriques exotiques (2-3-adique) → asymétrie irréductible.
- Géométrique (graphe, AC) → reformulations sans simplification.

## Prochaine direction

Itération 30 : tentative d'une **synthèse** des angles — combiner Tao (densité log 1) + Eliahou/Simons-de Weger (cycles courts exclus) + analyse fine de l'ensemble exceptionnel de Tao. Vraisemblablement encore en échec, mais c'est l'angle le moins exploré.