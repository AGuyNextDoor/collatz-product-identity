# Itération 13 — Décidabilité / logique du premier ordre

## Hypothèse

La conjecture s'exprime-t-elle dans un fragment décidable de l'arithmétique du premier ordre ? Si oui, vérification machine.

## Analyse

L'énoncé Collatz : `∀ n ∈ ℕ, ∃ k ∈ ℕ, T^k(n) = 1`.

- ∀∃ alternance — sortie de Σ_0^0 = formules sans quantificateurs.
- Arithmétique de Presburger (addition seule) : décidable. Mais T utilise multiplication par 3 et division par 2, **pas exprimables en Presburger** (la multiplication par une constante est OK, mais "n/2 si pair" est un branchement).
- Arithmétique de Skolem (multiplication seule) : décidable, mais on a aussi besoin de l'addition. Pas applicable.
- Arithmétique de Peano complète : indécidable (Gödel). Collatz pourrait être indépendant de PA, mais cela ne se démontre pas trivialement.

## Test : tentative d'expression Presburger sur version "linéarisée"

Considère T' : n ↦ 3n+1 inconditionnellement (sans test de parité). Alors T' est Presburger. Mais cela n'a aucun rapport avec Collatz — pour Collatz on a besoin de "if even then ... else ...", incompatible avec Presburger.

## Verdict : ÉCHEC

(α) Aucun fragment décidable connu de l'arithmétique ne capture la dynamique de T. La division par 2 conditionnelle introduit la non-linéarité essentielle.

(β) Possibilité spéculative : Collatz pourrait être **indépendant** des axiomes de Peano (ZFC-cohérent mais non démontrable). Cette possibilité a été soulevée par J. Conway via son théorème d'indécidabilité pour les Collatz généralisés, mais aucune preuve d'indépendance pour le cas spécifique de Collatz n'est connue.

(γ) Si Collatz est indépendant de PA, alors aucune preuve "finitaire" n'existe — il faudrait un argument utilisant des ordinaux > ε₀ ou des axiomes plus forts.

## À retenir

Cet angle ne donne pas de preuve mais clarifie l'horizon théorique : **on ne sait même pas si la conjecture est démontrable dans ZFC**. C'est un sérieux argument pour la difficulté.

## Prochaine direction

Itération 14 : refaire l'analyse de Tao en y greffant une hypothèse supplémentaire — par exemple, supposer "pas de cycle non trivial" comme axiome, puis voir si la densité log 1 + axiome donne la conjecture. Spoiler : non, car la divergence reste possible même sans cycle.