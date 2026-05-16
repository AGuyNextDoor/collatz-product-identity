# Itération 375 — IDÉES ORIGINALES nouvelles inspirées par la near-conjugacy

## Inspiration

L'iter 373 (near-conjugacy avec rotation par log_6 3) suggère que la **forme de l'erreur ε** est la clé. Si je peux dire quelque chose de fort sur ε(x), je ferme la lacune B.

## Idée originale 1 : ε(x) est une dérivée de Dirichlet

Conjecture : ε(x) = log_6(1 + 1/(5x)) − (correction) ≈ 1/(5x ln 6) pour x grand. Si vrai, alors :

  Σ_{k=0}^{N-1} ε(T^k(x))  ≈  (1/5 ln 6) Σ_{k=0}^{N-1} 1/T^k(x)

Et la borne Σ 1/T^k(x) ≤ Σ 1/n^? n'est **pas évidente** car T^k(x) peut osciller fortement.

**Si** on prouve Σ 1/T^k(x) < ∞ pour toute orbite finie (trivialement vrai si Collatz vraie, mais...), alors lemme B suit.

C'est exactement le piège : Σ 1/T^k(x) < ∞ ⇔ orbite finie ⇔ Collatz. Circulaire.

ÉCHEC pour cette idée.

## Idée originale 2 : Analogie avec Liouville / nombre de Liouville log_6(3)

Si log_6(3) est un nombre Liouville (existence d'approximations rationnelles arbitrairement bonnes), alors les itérés de la rotation ont des **résonances**. Si ce n'est PAS un Liouville (rapidement irrationnel, type Roth), alors équidistribution forte.

D'après le théorème de Gelfond-Schneider, log_6(3) = log 3 / log 6 = log 3 / (log 2 + log 3) est **transcendant**, mais pas Liouville (puissance d'irrationalité finie). Par Roth, |log_6(3) − p/q| ≥ C/q^{2+ε}.

Application : la somme cumulée Σ exp(2π i k α) est bornée pour α de type Roth. Si on peut transférer cette borne à Σ ε(T^k(x)), on ferme le lemme B.

Tentative : ε(x) ≈ c/x. Donc Σ ε ≈ c Σ 1/T^k(x). Pas une somme Σ exp(2π i k α). Pas directement transférable.

ÉCHEC mais idée prometteuse.

## Idée originale 3 : Conjugaison "modifiée" pour absorber ε

Soit Φ_ε(x) = Φ(x) + δ(x) une perturbation. Cherchons δ tel que Φ_ε(T(x)) = Φ_ε(x) + α exactement.

Équation : Φ(T(x)) + δ(T(x)) = Φ(x) + δ(x) + α
⇒ ε(x) + δ(T(x)) − δ(x) = 0
⇒ δ(x) − δ(T(x)) = ε(x)

C'est l'**équation cohomologique** : δ est solution si Σ ε(T^k(x)) converge le long de chaque orbite. **Exactement le lemme B**.

L'équation cohomologique a solution **ssi Σε est borné cumulé**. Donc lemme B ⇔ existence de δ. Reformulation propre mais pas plus tractable.

ÉCHEC.

## Bilan

3 idées originales, toutes **équivalentes au lemme B** par construction.

C'est cohérent avec ma règle : tout invariant simple est équivalent à Collatz. Pour franchir, il faudrait prouver une borne sur ε *indépendante* de l'orbite, ce qui exige une nouvelle compréhension de la dynamique.

Ma seule contribution productive : avoir reformulé le lemme B comme **équation cohomologique** δ − δ∘T = ε, qui est un cadre standard en théorie ergodique (Livshitz, Anosov). Il existe des **conditions suffisantes** pour résoudre l'équation cohomologique (Livshitz : si le système est hyperbolique et ε est Hölder, solution existe). **Mais T n'est pas hyperbolique au sens classique.**

Une approche genuinement nouvelle serait : prouver Livshitz pour T_2 (ou T̃) malgré sa non-hyperbolicité. C'est mon **angle d'attaque le plus original** de la boucle entière.

ÉCHEC mais piste claire.
