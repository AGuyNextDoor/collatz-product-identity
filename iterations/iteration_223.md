# Itération 223 — Collatz Phase Representation (Yoshiki 2025)

## Idée prétendue

Décomposer tout impair n en (HK, HRT, B) où :
- HK = "core of complexity"
- HRT = "rest"
- B = HK + HRT

L'auteur affirme qu'un théorème structurel force HK → 0 sous T.

## Analyse

L'article Medium (vulgarisation) **ne fournit aucune formule** précise pour HK, HRT, B. La "preuve" complète est sur Zenodo et n'a pas été acceptée par la communauté.

**Sans définition formelle de HK**, on ne peut pas vérifier l'argument. Trois scénarios probables :

(α) HK est défini circulairement (dépend de l'orbite future de n).
(β) HK = log n − f(n) où f est une fonction décroissante triviale qui ne capture rien.
(γ) HK contient une lacune logique cachée (cf iter 101).

## Verdict : ÉCHEC

Sans accès à la définition formelle de HK, c'est **invérifiable**. Les preuves auto-publiées de Collatz se multiplient (Wey 2025, Mazur 2024, Preece-Batenin 2025, Yoshiki 2025) et **aucune** n'a passé le filtre du peer-review mathématique sérieux.

Pattern : chaque "preuve" introduit un objet mystérieux (HK, S³, Zeckendorf height, ...) dont la "décroissance" est affirmée mais non démontrée — exactement la même structure que l'itération 04 (Lyapunov) avec un déguisement.

## Source

[Yoshiki Medium 2025](https://medium.com/@u.yoshiki.phys/breaking-collatz-conjecture-proof-finalized-b722d4af343d).

ÉCHEC.
