# Itération 25 — Graphe de Schreier de Syracuse

## Idée originale

Considérons le **graphe de Schreier** Sch(T) :
- sommets : ℕ
- arêtes orientées : n → T(n)

Sch(T) est un graphe fonctionnel (un seul successeur par sommet). Si Collatz est vraie : Sch(T) est un arbre enraciné en 1 (avec la boucle 1 → 4 → 2 → 1 comme cœur cyclique trivial).

## Question nouvelle

Si on considère le **graphe non orienté** sous-jacent Sch(T)_∞, est-ce un graphe expansif (au sens de Cheeger : constante isopérimétrique h > 0 uniforme) ?

L'expansion d'un graphe est une propriété **spectrale globale** qui pourrait, *en principe*, encoder la convergence de toutes les orbites par un argument de mixage.

## Calcul de la constante de Cheeger sur quotient

Considérons le quotient Sch(T)_∞ / ∼ où n ∼ m ⇔ même classe d'orbite. Si la conjecture est vraie, le quotient a 1 sommet.

Sur le graphe complet Sch(T)_∞ avant quotient :
- Degré entrant de n : nombre de préimages de n.
  - n a toujours pour préimage 2n.
  - n a la préimage (n−1)/3 si n ≡ 1 (mod 3) et (n−1)/3 est impair, soit ssi (n−1)/3 mod 2 = 1, soit n ≡ 4 (mod 6).
  - Sinon une seule préimage.
- Degré sortant : 1 (chaque n a un seul T(n)).

Donc le graphe est *quasi*-régulier : degré moyen entrant ≈ 4/3.

**Théorème (Cheeger discret)** : pour un graphe régulier de degré d, λ₂(L)/2 ≤ h(G) ≤ √(2 d λ₂(L)), où L = laplacien, λ₂ = trou spectral.

Pour Sch(T) : si h > 0, on a un mélange exponentiel, donc l'orbite "explore" tout le graphe — et tout sommet doit être visité par toute orbite assez longue. Cela impliquerait que toute orbite contient 1.

**Mais Sch(T) n'est pas un graphe fini.** L'expansion sur ℕ infini se mesure dans un sens limite (Følner), et la définition n'est pas standard.

## Verdict : ÉCHEC

(α) L'expansion sur graphe infini est mal définie sans choix de mesure. Le choix naturel (mesure de comptage) donne expansion 0 (le graphe est arbore-comme).

(β) Même si on prouvait h > 0 dans un sens raffiné, cela donnerait "mélange typique" — pas "toute orbite visite 1".

(γ) C'est essentiellement une reformulation de l'ergodicité (itération 03) en termes de graphes.

## À retenir

Le graphe de Schreier est un outil de visualisation mais pas un instrument de preuve. Il code la dynamique mais ne la simplifie pas.

## Prochaine direction

Itération 26 : *vraiment* sortir des cadres connus — tenter d'encoder Syracuse en **algèbre de Hopf** ou **groupe libre** et exploiter une non-trivialité algébrique.