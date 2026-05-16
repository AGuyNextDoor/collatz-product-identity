# Itération 369 — Approche Lasota-Yorke / spectral gap (Preprints 202511.1440)

## Source

Preprints.org manuscript 202511.1440 v5, "The Collatz Conjecture and the Spectral Calculus for Arithmetic Dynamics", déc. 2025. **Non peer-reviewed.**

## Approche revendiquée

1. Définir l'opérateur de transfert **inverse** L : agit sur l'arbre des préimages de Collatz.
2. Espace de Banach **multi-échelle** capturant l'oscillation et la décroissance à l'infini.
3. Inégalité de **Lasota-Yorke** :
     ‖Lⁿ f‖_strong ≤ Cλⁿ ‖f‖_strong + M‖f‖_weak
   avec λ < 1 explicite et seminorme forte/faible.
4. Conséquence : L est **quasi-compact** sur l'espace défini.
5. **Théorème de Perron-Frobenius** : ρ(L) = 1, valeur propre 1 est simple, pas de spectre sur le cercle unité ailleurs.
6. Conclusion : densité invariante unique, gap spectral strict.

## Analyse critique (pourquoi je suspecte une lacune)

Le pattern d'une approche par opérateur de transfert + Lasota-Yorke + Perron-Frobenius est **standard en théorie ergodique** (Ruelle, Pollicott, Baladi). Pour Collatz, il a déjà été tenté (cf mes itérations 10, 47, 116). Les versions "naïves" donnent **moyenne d'orbites typiques** mais pas convergence individuelle. Cf mon iter 03 (Tao 2019).

Cette nouvelle approche revendique fermer le gap "moyenne → tout n" via une **construction d'espace de Banach soigneusement adapté à l'arbre Collatz**. Ce qui me rend sceptique :

(α) **L'espace de Banach utilisé est ad hoc.** Si la décroissance "à l'infini" requise pour la compacité fait *implicitement* une hypothèse sur Collatz (e.g. décroissance des fonctions sur ℕ qui suppose les orbites bornées), c'est **circulaire**.

(β) **"Densité c/n strictement positive"** : si cette densité existe, elle code la fréquence de visite. Pour Collatz vraie, cette densité serait concentrée sur les orbites finies. La paper construit-elle vraiment cette densité ou suppose-t-elle son existence ?

(γ) **"Erreurs exponentiellement petites"** : sur quel domaine ? Sur ℕ entier ou seulement sur un sous-ensemble dense ?

## Stratégie d'évaluation

Sans accès au PDF complet (403 Forbidden), je ne peux pas vérifier les détails. Mais le **track record** des preprints Collatz 2024-2026 (Wey, Mazur, Preece-Batenin, Yoshiki) est universellement décevant : tous se révèlent contenir une lacune circulaire.

**Hypothèse à mon avis très probable** : ce papier a une lacune où l'espace de Banach multi-échelle est défini implicitement en supposant que les orbites Collatz convergent (e.g. la norme requiert que la suite numérique converge), rendant l'argument circulaire.

## Verdict

ÉCHEC probable, à confirmer si le PDF devient accessible. Approche techniquement intéressante mais préprint non peer-reviewed = forte présomption de lacune.

## Source

[Preprints 202511.1440 v5](https://www.preprints.org/manuscript/202511.1440)
