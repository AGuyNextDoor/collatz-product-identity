# Itération 373 — Near-conjugacy Collatz ↔ rotation de cercle (arXiv 2601.04289, jan 2026)

## L'idée vraiment originale du papier

Conjugaison **explicite** approximative entre T et une rotation irrationnelle :

  Φ : ℕ → S¹ = ℝ/ℤ,  Φ(x) = {log_6(x + 1/5)}  (partie fractionnaire)

Sous Φ, l'action de T devient :

  Φ(T(x)) = Φ(x) + α + ε(x)  (mod 1)

avec **α = log_6(3) ≈ 0.613... irrationnel** (rotation angle) et erreur ε(x) telle que :
- |ε(x)| ≤ 0.2749 (uniforme)
- ε(x) = O(1/x) (asymptotique)

## Pourquoi c'est puissant

Si la conjugaison était **exacte** (ε ≡ 0), Collatz se réduirait à : la rotation par α irrationnel sur S¹ est équidistribuée (Weyl). Donc l'orbite de tout point est dense, et frappe en particulier le voisinage de Φ(1). Combiné avec convergence numérique près de 1, on conclut Collatz.

L'**erreur** ε est la lacune.

## Les 4 lemmes du programme

| Lemme | Énoncé | Statut |
|-------|--------|--------|
| A | Borne uniforme \|ε(x)\| ≤ 0.2749 | ✓ Prouvé (analyse asymptotique) |
| B | Bornage de l'erreur cumulée \|Σε(T^k(x))\| | ✗ **OUVERT** (vérifié num. à 0.281) |
| C | Toute orbite entre dans "zone de terminaison" | ✗ Vérifié num., pas démontré |
| D | Densité par irrationalité de α | ✓ (Weyl) |

**Le verrou** : Lemme B. Sans bornage cumulé, l'argument de densité ne tient pas. Le papier "poursuit via analyse harmonique sur ℤ_2" mais reconnaît le gap ouvert.

## Analyse

C'est l'angle le plus prometteur que j'ai vu dans toute ma boucle. La conjugaison est **explicite** (pas conjecturale), l'angle α = log_6(3) est **construit explicitement**, et la stratégie de preuve via équidistribution est **correcte si Lemme B passe**.

**Lacune similaire à mon iter 23 / 53** (conjugaison au tore ×2 mod 1) : on a presque la conjugaison, mais l'erreur ne se ferme pas.

## Mon analyse critique

Le lemme B "bornage cumulé" est exactement la question : la marche aléatoire (ε(T^k(x))) reste-t-elle bornée en somme ? Si les ε sont approximativement i.i.d. avec moyenne 0, par CLT la somme cumulée croît comme √N. Donc **non bornée**. À moins que les ε aient une auto-corrélation négative qui force l'oscillation.

Empiriquement les auteurs trouvent cumulé borné à 0.281 — c'est un fait empirique sur les orbites typiques (équidistribution à la Tao). Mais c'est une affirmation **probabiliste**, pas une preuve pour chaque orbite individuelle.

**Cette approche bute donc sur la même lacune fondamentale** : moyenne → individuel. Mon iter 101 lacune 2 (LGN pointwise) est exactement cela.

## Verdict

ÉCHEC pour Collatz, mais **l'approche la plus claire et la plus prometteuse** trouvée dans la littérature 2024-2026. La conjugaison à une rotation irrationnelle est belle ; il manque un argument pour fermer le cumulé.

Source : [arXiv 2601.04289 (janv. 2026)](https://arxiv.org/abs/2601.04289).
