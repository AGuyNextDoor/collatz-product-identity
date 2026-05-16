# Itération 42 — K-théorie / catégorification du monoïde de Syracuse

## Tentative

Construire une catégorie C avec :
- Objets : entiers n ∈ ℕ.
- Morphismes : n → m s'il existe k tel que T^k(n) = m.

C est une catégorie de pré-ordre (au plus une flèche entre deux objets). Sa K-théorie K_0(C) capturerait-elle une obstruction à la connectivité ?

## Analyse

K_0(C) = groupe abélien libre engendré par les composantes connexes de C. Si Collatz est vraie, C est connexe → K_0 = ℤ. Si Collatz est fausse, C a plusieurs composantes → K_0 = ℤ^r avec r > 1.

Donc K_0(C) = ℤ ⇔ Collatz vraie. C'est trivialement équivalent — aucun gain.

## Verdict : ÉCHEC

La K-théorie ne donne pas une voie de calcul, elle reformule la conjecture.

## Prochaine direction

Itération 43 : approche par **théorie ergodique non-commutative** (algèbres de von Neumann).