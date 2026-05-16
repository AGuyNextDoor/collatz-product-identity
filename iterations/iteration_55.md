# Itération 55 — Diophantienne effective sur 2-3-rationaux

## Tentative

Un 2-3-rationnel est un nombre de la forme p/q avec p, q ∈ {2^a 3^b}. L'orbite de Syracuse vit dans les 2-3-rationaux.

Théorème (Stewart 1980, Tijdeman 1973) : il y a un nombre fini de paires (2-3-rationnels, 2-3-rationnels) dont la différence est 1. Plus généralement, |2^a 3^b − 2^c 3^d| est minorée par un polynôme en max(a, b, c, d)^{-κ}.

## Application à Syracuse

Une orbite divergente parcourt une suite d'entiers de la forme a_J = (3^J a_0 + R_J) / 2^{E_J}. Tous les facteurs sont 2-3-rationnels. La contrainte "a_J entier" force des annulations spécifiques entre 2- et 3-puissances.

Stewart/Tijdeman donne une borne sur ces annulations, mais d'une force comparable à Baker (iter 02, 20). Insuffisant pour exclure la divergence.

## Verdict : ÉCHEC

Même obstruction qu'iter 02/20 sous forme légèrement différente.
