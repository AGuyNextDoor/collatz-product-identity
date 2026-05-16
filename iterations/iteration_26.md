# Itération 26 — Reformulation en groupe libre F₂

## Idée originale (peut-être inédite)

À chaque entier n ≥ 1, associons un mot dans le groupe libre F₂ = ⟨a, b⟩ par sa séquence de parités jusqu'à 1 :
- pas pair (n → n/2) : lettre `a`
- pas impair (n → 3n+1) : lettre `b`

Notons w(n) ∈ F₂ ce mot. Par exemple :
- n = 4 → w = a a (pair, pair)
- n = 5 → w = b a a a (impair → 16, pair → 8, pair → 4, pair → 2, pair → 1) — recompte : 5→16→8→4→2→1, donc w = b a a a a (5 lettres). Mais on ne compte que jusqu'à atteindre 1 → 4 lettres après b ? 5→16 (b), 16→8 (a), 8→4 (a), 4→2 (a), 2→1 (a). Donc w(5) = b a a a a.

## Tentative

Si on définit l'application w : ℕ_{≥1} → F₂, alors :
- w(1) = ε (mot vide, car déjà à 1)
- w(2k) = a · w(k)
- w(2k+1) = b · w(6k+4) = b a · w(3k+2)        (car 6k+4 = 2(3k+2))

Donc w satisfait l'équation récursive :
  w(2k+1) = b a · w(3k+2)
  w(2k) = a · w(k)

et w(1) = ε.

## Questions originales

(Q1) **L'image w(ℕ) ⊂ F₂ a-t-elle une description algébrique** ? Par exemple : forme-t-elle un langage régulier ? Algébrique (CFL) ? Récursif ?

(Q2) **Existe-t-il un morphisme de groupes ψ : F₂ → G fini tel que ψ ∘ w est une fonction constante** ? Si oui, on a un invariant fini.

(Q3) **Une orbite divergente correspondrait à un mot infini à l'envers** — élément du complété de Cantor F̂₂. La conjecture devient « w(ℕ) ⊂ F₂ et non F̂₂ \ F₂ ».

## Analyse de (Q2)

Pour qu'un morphisme ψ : F₂ → G fini soit constant sur l'image de w, il faudrait que ψ(a · w(k)) = ψ(b a · w(3k+2)) pour tout k ≥ 1.

i.e. ψ(a) · ψ(w(k)) = ψ(ba) · ψ(w(3k+2)).

Or ψ(w(k)) et ψ(w(3k+2)) sont les valeurs en k et 3k+2, mais l'image w(k) prend toutes les valeurs possibles sur ℕ — donc cette équation force ψ(a) = ψ(ba), soit ψ(b) = 1_G.

Si ψ(b) = 1_G, alors ψ(w(n)) ne dépend que du nombre de `a`, soit la somme des e_j. ψ doit aussi vérifier ψ(a^E) = constant pour tout E, donc ψ(a) = 1_G. Donc ψ trivial.

**Conclusion (Q2) :** aucun invariant fini non trivial dans F₂. C'est négatif.

## Analyse de (Q1)

Plus subtil. w(ℕ) est un sous-ensemble de F₂. Est-il décidable ?

Conjecture (de moi-même, à examiner) : w(ℕ) est **récursivement énumérable** mais **non décidable** (car appartenir à w(ℕ) implique être préimage d'un n ∈ ℕ par w, donc résoudre Syracuse partiellement).

En fait, l'inverse w^{-1} : w(ℕ) → ℕ est calculable :
  w^{-1}(ε) = 1
  w^{-1}(a · u) = 2 · w^{-1}(u)
  w^{-1}(b · u) = (w^{-1}(u) − 1)/3  si cela donne un entier impair, sinon non défini

Donc on peut décoder. Mais l'image de w est exactement {mots dont le décodage donne un entier positif et tombe sur 1}.

## Verdict : ÉCHEC mais piste curieuse

(α) (Q2) répond négatif : aucun invariant fini.

(β) (Q1) répond que w(ℕ) est défini par un algorithme de décodage qui suppose la convergence (le décodage doit aboutir à un entier en 1) — circulaire.

(γ) L'encodage en F₂ ne donne pas plus d'information que la dynamique elle-même.

## À retenir

L'angle « groupe libre / monoïde libre » réduit Collatz à une question de décidabilité sur un langage formel — qui s'avère aussi difficile que la conjecture elle-même.

**Idée encore plus exotique** : interpréter ce langage comme un sous-shift et étudier sa **dimension de Hausdorff topologique**. Cela reviendrait à l'entropie topologique de T, étudiée par Lagarias — sans nouveau résultat.

## Prochaine direction

Itération 27 : essai *vraiment* original — encoder Syracuse dans le langage d'un **automate cellulaire bidimensionnel** et chercher des structures émergentes.