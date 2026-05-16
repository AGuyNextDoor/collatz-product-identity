# Setup Environnement Lean 4 + Mathlib

## Statut actuel

**Lean / Lake / Elan** : non installés sur cette machine.

## Installation recommandée

### Étape 1 : Installer `elan` (gestionnaire de versions Lean)
```bash
curl https://raw.githubusercontent.com/leanprover/elan/master/elan-init.sh -sSf | sh
source $HOME/.elan/env
```

### Étape 2 : Tester avec un mini projet
```bash
cd /tmp
mkdir test_lean && cd test_lean
lake init test_lean
echo 'def hello := "Hello, Lean!"' > Test.lean
lake build
```

### Étape 3 : Cloner Mathlib (pour Janik et mes preuves)
```bash
cd /Users/martinvielvoye/syracure_proof
lake new collatz_proofs math
# ou cloner Mathlib directement
cd /tmp
git clone https://github.com/leanprover-community/mathlib4.git
cd mathlib4
lake exe cache get  # télécharge les .olean pré-compilés (~5 GB)
```

### Étape 4 : Vérifier le repo Janik
```bash
cd /tmp/syracuse-confinement/lean4
lake build  # devrait compiler tout avec 13 sorrys
```

## Ce que je pourrais faire avec Lean fonctionnel

### Priorité 1 : Vérifier mon `CollatzPartial.lean`
```bash
cd /Users/martinvielvoye/syracure_proof/lean
# Adapter pour Mathlib
lake build
```
Confirme que mes 6 lemmes (T(1)=4, etc.) sont vraiment vérifiés.

### Priorité 2 : Attaquer un sorry SIMPLE de Janik
Janik a des "sorrys exploratoires" qui ne sont **pas** sur le chemin critique. Par exemple :
- `spectral_gap_transfer` (SpectralGap.lean:293) : "T₃ contracts L² norm by 1/9"

C'est une borne **simple** sur opérateur de transfert qui pourrait être prouvée par analyse Fourier standard.

### Priorité 3 : Encoder ma Conjecture 395.1
```lean
def correctionRatio (n t : ℕ) : ℚ := 
  correction n t / (n * 3^(nu3 n t))

theorem conjecture_395_1 (n : ℕ) (hn : n ≥ 1) (t : ℕ) :
    correctionRatio n t ≤ 0.253 := sorry
```

Puis tenter de prouver. Échec attendu, mais formalisation utile.

### Priorité 4 : Connecter Conjecture 395.1 → seq_eq_one_of_pow_bound
```lean
theorem collatz_from_conjecture_395_1
    (hconj : ∀ n t, correctionRatio n t ≤ 0.253)
    (n : ℕ) (hn : n ≥ 1) :
    ∃ k, T^[k] n = 1 := by
  -- Apply seq_eq_one_of_pow_bound with C = ⌈0.253 * n⌉
  sorry
```

Cela serait un **vrai théorème conditionnel** Lean : "si Conjecture 395.1 vraie, alors Collatz suit", machine-vérifié.

## Ressources nécessaires

- ~5 GB disque pour Mathlib pré-compilé
- ~30 min pour `lake exe cache get` premier setup
- Compilation incrémentale pour les expérimentations

## Alternative : Lean web playground

Sans installation locale : https://live.lean-lang.org/ permet d'expérimenter en ligne, mais pas avec Mathlib complet ni Janik.

## Décision

Je ne peux pas installer Lean dans cette session (pas de privilèges sudo apparents). Je peux :
1. Continuer à produire des **sketches Lean** dans `lean/`.
2. Vérifier syntaxiquement par inspection.
3. Préparer un script d'installation pour le user.

Pour vraiment avancer, l'install est nécessaire. Sans cela, je travaille en "Lean-style pseudo-code".
