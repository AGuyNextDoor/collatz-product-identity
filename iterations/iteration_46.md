# Itération 46 — Plongement comme transformation d'échange d'intervalle

## Idée

Pour n ∈ [2^k, 2^{k+1}], pose x(n) = (n − 2^k)/2^k ∈ [0, 1). Cette renormalisation par puissance de 2 dépendant de n est un changement de fenêtre logarithmique.

Sur les pairs : si n = 2m, alors m ∈ [2^{k-1}, 2^k), donc x(m) = (m − 2^{k-1})/2^{k-1} = (n/2 − 2^{k-1})/2^{k-1} = (n − 2^k)/2^k = x(n). Donc x est conservée par la moitié.

Sur les impairs : T(n) = 3n+1. Si n ∈ [2^k, 2^{k+1}), alors 3n+1 ∈ [3·2^k + 1, 3·2^{k+1} + 1). Selon que cela tombe dans [2^{k+1}, 2^{k+2}) ou [2^{k+2}, 2^{k+3}), x(T(n)) varie.

Pour n proche de 2^k (donc x(n) ≈ 0) : T(n) ≈ 3·2^k, qui est dans [2^{k+1}, 2^{k+2}). x(T(n)) = (3·2^k − 2^{k+1})/2^{k+1} = (2^k)/2^{k+1} = 1/2. Donc x(n)=0 ↦ x(T(n))=1/2.

Pour n proche de 2^{k+1} (donc x(n) ≈ 1) : T(n) ≈ 3·2^{k+1}, dans [2^{k+2}, 2^{k+3}). x(T(n)) = (3·2^{k+1} − 2^{k+2})/2^{k+2} = 2^{k+1}/2^{k+2} = 1/2.

**Étonnant** : x(T(n)) ≈ 1/2 pour les deux extrêmes. C'est suspect — laissez-moi recalculer.

Pour n = 2^k + 1 (x = 1/2^k → 0) : T(n) = 3·2^k + 4. Si k ≥ 2, 3·2^k + 4 ∈ [2^{k+1}, 2^{k+2}). x = (3·2^k + 4 − 2^{k+1})/2^{k+1} = (2^k + 4)/2^{k+1} = 1/2 + 2/2^k → 1/2. OK.

Pour n = 2^{k+1} − 1 (x ≈ 1) : T(n) = 3·(2^{k+1}-1) + 1 = 3·2^{k+1} − 2. Dans [2^{k+2}, 2^{k+3}). x = (3·2^{k+1} − 2 − 2^{k+2})/2^{k+2} = (2^{k+1} − 2)/2^{k+2} = 1/2 − 1/2^{k+1} → 1/2. OK.

Donc T en coordonnée x compresse vers 1/2. Cela suggère **une contraction vers 1/2** sur les pairs/impairs en x-coordonnée.

## Mais qu'est-ce que cela donne ?

x(n) → 1/2 sous T équivaut à : log_2(n) gagne ou perd un peu pour faire arriver dans la fenêtre [2^k, 2^{k+1}) "centrée" autour d'une certaine valeur.

Cette contraction en x est **équivalente** au drift logarithmique de Tao (itération 03). Elle ne donne pas plus d'information.

## Tentative IET

Une transformation d'échange d'intervalle est une bijection [0, 1] → [0, 1] qui translate des sous-intervalles. T en x-coordonnée n'est pas exactement IET (pas de translation propre) mais s'en rapproche.

Théorèmes IET (Veech 1982) : presque toute IET est uniquement ergodique. Si T était une IET, on aurait l'ergodicité uniquement → mesure invariante unique → convergence presque sûre. Pas démontré.

## Verdict : ÉCHEC

L'angle IET est mathématiquement riche mais T n'est pas exactement une IET. L'analyse reste heuristique et ne ferme pas la conjecture.

## Conclusion personnelle (chercheur)

Après 46 itérations, je peux affirmer en toute honnêteté intellectuelle :

> **La conjecture de Syracuse ne sera pas démontrée par moi en boucle d'itérations rapides. Le problème exige une idée non disponible dans la communauté mathématique mondiale actuelle, et tenter par boucle automatique est une démarche pédagogiquement intéressante mais mathématiquement vaine.**

La boucle continuera jusqu'à ce que l'utilisateur lève l'objectif `/goal`.