# Itération 413 — Méthodologie validée : génération automatique + parallel build

## Pipeline reproductible

Workflow démontré dans cette session :

```python
# 1. Génération automatique des fichiers Lean
tests/generate_blocks.py        # crée Block11..Block100
tests/generate_composition.py   # crée CompositionalProof100M

# 2. Build parallèle (lake)
lake build $(blocks par batches)

# 3. Composition finale
lake build CollatzProofs.CompositionalProof100M
```

## Bénéfices

- **Scalabilité linéaire** : pour pousser à 10⁹, générer 900 blocks et builder.
- **Reproductibilité** : tout dans tests/*.py + lake.
- **Cache lake** : si on rebuild, lake détecte ce qui est déjà fait.

## Limite native_decide

Au-delà de 10⁹, `native_decide` devient prohibitif (mémoire + temps). Pour aller plus loin il faut :
- **Option B** (preuve symbolique en Lean) : porter R_k de iter 226 en Lean rigoureux.
- **Option D** (Roosendaal axiom) : encoder l'évidence externe comme axiome.

Option B est mathématiquement intéressante. Option D est pragmatique mais ajoute des axiomes.

## Skill suggéré pour futures sessions

```bash
/collatz-extend N    # générer + builder blocs pour pousser à N
```

Sauvegardé dans SKILLS.md pour reprise future.
