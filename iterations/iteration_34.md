# Itération 34 — Représentation dans SL(2, ℝ) / géométrie hyperbolique

## Idée originale

T₂ a deux branches :
- pair : x ↦ x/2  →  matrice diag(1/2, 1) ∈ GL(2, ℝ) si on encode n = (x, 1).
- impair : x ↦ (3x+1)/2 → matrice [[3/2, 1/2], [0, 1]].

Donc T₂ = A · v si pair, B · v si impair, où
  A = [[1/2, 0], [0, 1]],  B = [[3/2, 1/2], [0, 1]]

Action sur v = (n, 1)^T.

## Question originale

Le **monoïde** engendré par A et B dans GL(2, ℝ) a-t-il une structure qui force la convergence ?

## Analyse

A et B commutent ? AB vs BA :
  AB = [[3/4, 1/4], [0, 1]]
  BA = [[3/4, 1/2], [0, 1]]

Non commutent. Le monoïde ⟨A, B⟩ est non-abélien.

Déterminants : det(A) = 1/2, det(B) = 3/2. Donc det(M_w) pour un mot w = produit des A,B dans l'ordre = (1/2)^E · (3/2)^J où E = nombre de A, J = nombre de B.

Pour orbite jusqu'à 1 partant de n :
  det(M_w) = (1/2)^E · (3/2)^J = (final / initial) = 1/n

donc (3/2)^J / 2^E = 1/n, soit 3^J / 2^{E+J} = 1/n, soit 2^{E+J} = n · 3^J. Cela donne **l'identité fondamentale** de Syracuse (compatible avec itération 02 sous-jacente).

## Idée : représentation hyperbolique

Les matrices A, B sont du type "ax+b" : action sur ℝ par x ↦ ax+b. Le groupe ax+b est un sous-groupe résoluble (en fait métabélien) de Aff(1, ℝ).

Le monoïde ⟨A, B⟩ ⊂ Aff(1) agit sur ℝ_{>0}. La conjecture devient : pour tout n ∈ ℕ, l'orbite de n sous le monoïde **engendré par les choix successifs déterministes** atteint 1.

**Mais** les choix sont déterministes (forcés par la parité), pas libres. Donc on étudie un mot spécifique pour chaque n, pas le monoïde libre.

Le monoïde libre ⟨A, B⟩ a une structure de groupe résoluble dans Aff(1) ; sa croissance polynomiale donne des bornes sur des compositions arbitraires. Mais pour Collatz on a besoin de bornes sur des mots **spécifiques**, pas génériques.

## Verdict : ÉCHEC

La représentation matricielle ouvre la porte à la géométrie hyperbolique sur Aff(1, ℝ) (≃ demi-plan), mais ne donne pas d'outil de convergence pour les mots de Syracuse spécifiques.

C'est une reformulation élégante mais sans gain.

## Prochaine direction

Itération 35 : tentative d'utiliser **Teichmüller / dynamique du flot géodésique** sur le demi-plan modulo le monoïde ⟨A, B⟩. Probablement encore en échec — c'est de la théorie ergodique en habillage géométrique.