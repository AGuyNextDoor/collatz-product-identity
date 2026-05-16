# Itération 14 — Combinaison "Tao + axiome anti-cycle"

## Hypothèse

Supposons admis (a) Théorème de Tao (densité log 1) ET (b) "Aucun cycle non trivial". Alors la conjecture est-elle vraie ?

## Analyse

(a) + (b) donne :
- Tao : pour densité log 1 des n, T^k(n) atteint des valeurs arbitrairement petites.
- (b) : la seule orbite bornée est l'orbite triviale 1 → 4 → 2 → 1.

Donc pour densité log 1 des n, T^k(n) descend infiniment, ne rebondit pas sur un cycle, donc → 1.

**Mais densité log 1 ≠ tout n.** L'ensemble exceptionnel (densité log 0) pourrait contenir :
- Des n avec orbite divergente vers +∞ (non exclue par Tao ni par (b)).
- Des n avec orbite oscillante non bornée (sup = ∞, inf > 0).

Pour passer à "tout n", il faut **aussi** exclure la divergence individuelle, problème (D), qui reste ouvert même avec Tao + (b).

## Conclusion

(a) + (b) ne suffisent **pas**. Il faut le triplet (a) + (b) + (c) où (c) = "aucune orbite divergente". Et (c) seul implique presque directement Collatz (modulo cas borné).

Donc tout réside dans (c) : l'**absence d'orbite divergente vers +∞**.

## Test

Résultat : `sup_{n ≤ 10⁵} log2(orbit_max(n))/log2(n) = 2.77`, atteint en n=27.

Empiriquement, le ratio est borné par ~3 sur la plage testée (et reste borné par ~3 jusqu'à 2⁶⁸ d'après Roosendaal). Cohérent avec "pas de divergence", mais aucune borne théorique uniforme.

## Verdict : ÉCHEC

(α) Tao + non-cycle ne suffisent pas — il manque le bloc (c) "pas de divergence individuelle".

(β) (c) à lui seul est essentiellement équivalent à la conjecture pour les orbites non bornées.

(γ) Aucune technique connue n'attaque directement (c). C'est la version "individuelle" du problème, là où les techniques ergodiques échouent.

## À retenir

La conjecture se décompose en (b) "pas de cycle" + (c) "pas de divergence". (b) est presque résolu (Eliahou, Simons–de Weger). **(c) est le cœur du problème** et n'a aucune attaque connue qui ne soit pas circulaire ou probabiliste.

## Prochaine direction

Itération 15 : tentative de monter sur (c) par un argument de **rigidité diophantienne** — montrer que si une orbite divergeait, les puissances de 2 et de 3 le long de l'orbite vérifieraient une contrainte impossible.
