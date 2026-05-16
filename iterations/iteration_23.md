# Itération 23 — Identité combinatoire sur 2^E, 3^J, R_J

## Construction

De l'itération 02 :
  a_J · 2^{E_J} = 3^J · a_0 + R_J

où R_J = Σ_{j=0}^{J-1} 3^{J-1-j} · 2^{e_{j+1}+…+e_{J-1}}.

Factorisation de R_J : posons s_j := e_{j+1} + … + e_{J-1} (somme cumulée à partir de j+1). Alors

  R_J = Σ_{j=0}^{J-1} 3^{J-1-j} · 2^{s_j}

avec s_{J-1} = 0, s_{j} − s_{j+1} = e_{j+1}.

## Tentative d'identité

Si on prend tous les e_j = 1 (cas extrême "presque toujours impair") : E_J = J, et
  R_J = Σ 3^{J-1-j} · 2^{J-1-j} = Σ 6^{J-1-j} = (6^J − 1) / 5

et 2^{E_J} = 2^J, donc l'équation devient

  a_J · 2^J = 3^J · a_0 + (6^J − 1)/5
  a_J = (3/2)^J · a_0 + (6^J − 1)/(5 · 2^J)

(6/2)^J = 3^J, donc a_J ≈ (3/2)^J · a_0 + 3^J/5, qui diverge. Mais ce cas (tous les e_j = 1) n'est pas atteint génériquement — il exige que chaque (3a_j + 1) soit ≡ 2 (mod 4), c'est-à-dire a_j ≡ 1 (mod 4), donc la suite de résidus mod 4 est figée. Cela impose une orbite très spéciale qu'on peut analyser :

a_0 ≡ 1 (mod 4) ; a_{j+1} = (3 a_j + 1)/2 doit aussi être ≡ 1 (mod 4). Calcul :
  Si a_j ≡ 1 (mod 8), a_{j+1} = (3·1 + 1)/2 = 2 (mod 4), donc a_{j+1} pair — contradiction avec « tous les e_j = 1 ».
  Si a_j ≡ 5 (mod 8), a_{j+1} = (3·5 + 1)/2 = 8 (mod 4) = 0 (mod 4) — encore contradiction.

Donc le cas extrême tous-e_j = 1 est **impossible** au-delà de quelques étapes. L'orbite obtient nécessairement des e_j ≥ 2 à intervalles bornés.

## Conséquence

Le « cas le pire » (tous e_j = 1) ne survient pas. En moyenne, par le drift de Tao, E_J/J = log₂ 3. Mais on n'a pas une **borne inférieure stricte** sur E_J/J − log₂ 3.

## Verdict : ÉCHEC

Cette analyse combinatoire montre que les orbites « pire-cas théoriques » sont auto-contradictoires sur quelques étapes, mais ne ferme pas la conjecture. Toujours la même obstruction : on ne sait pas borner E_J/J − log₂ 3 par un ε > 0 uniforme.

## Prochaine direction

Itération 24 : abandonner les approches « classiques ». Tenter une formulation **categorical / motivic** — encoder T comme morphisme dans une catégorie dérivée. Spoiler : Syracuse n'est pas un objet de catégorie naturelle.