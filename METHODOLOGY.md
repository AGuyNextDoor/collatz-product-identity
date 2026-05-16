# Méthodologie ultra-performante — inspirée AlphaProof, Ax-Prover, Aletheia, Goedel-Prover

## Principes (synthèse des 8 papiers 2024-2026)

1. **Décomposition** : viser des sous-énoncés prouvables au lieu du théorème global (Aletheia, Goedel-Prover).
2. **Vérification mécanique** : chaque pas est vérifié symboliquement, pas seulement testé numériquement (AlphaProof, Lean).
3. **Hybride** : LLM (raisonnement) + moteur symbolique (vérification) + retrieval de lemmes (HILBERT).
4. **Arbre de preuve avec backtracking** : si une branche échoue, on remonte et on essaie autrement (BFS-Prover, DeepSeek-Prover).
5. **Mesure quantitative** : à chaque itération, on chiffre l'avancée (% de ℕ couvert, k max, lemmes prouvés).
6. **Composition modulaire** : les résultats partiels s'agrègent en théorèmes plus larges.
7. **Sources citées** : tout théorème invoqué a une référence (peer-reviewed > preprint > Medium).

## Pseudo-algorithme de boucle

```
state = {covered: 0%, k_max: 0, lemmas: [], failed_angles: []}

while not (state.covered = 100% AND lacunes_collatz_fermées):
    i ← next iteration
    
    # 1. SÉLECTION : choisir un sous-but qui maximise l'attente
    target ← pick_target(state)
      - prioriser : étendre k de 1 (gain marginal mesurable)
      - alternative : combiner deux lemmes déjà prouvés
      - sinon : explorer un angle inutilisé
    
    # 2. HYPOTHÈSE : énoncer formellement
    H ← formal_statement(target)
    
    # 3. PREUVE ATTEMPTÉE PAR ÉTAPES
    proof_tree ← initialize_BFS()
    while proof_tree.unverified_nodes:
        node ← proof_tree.next()
        try:
            verify(node, sympy)   # ou Lean si dispo
        except Failure:
            proof_tree.backtrack()
    
    # 4. RÉSULTAT
    if proof_tree.complete:
        state.lemmas.append(H)
        state.covered ← recompute_coverage(state.lemmas)
        state.k_max ← max(state.k_max, k_used)
    else:
        state.failed_angles.append((target, failure_reason))
    
    # 5. PROGRESSION QUANTIFIÉE
    log(i, state.covered, state.k_max, |state.lemmas|, |state.failed_angles|)

return state.lemmas  # corpus de théorèmes partiels prouvés
```

## Critères de succès

| Métrique | Avant Aletheia (iter 1-225) | Après (iter 226+) | Objectif |
|----------|------------------------------|-------------------|----------|
| Théorèmes prouvés | 0 | 2 (iter 226, 227) | ≥ 10 |
| Couverture ℕ | 0 % | 97.14 % | ≥ 99.99 % |
| k max | 1 | 18 | ≥ 25 |
| Lemmes en Lean | 0 | 0 | ≥ 1 |

## Différences avec ma boucle précédente

- **Avant** : "tentative ⇒ échec ⇒ documenter ⇒ recommencer". Aucun cumul.
- **Après** : "sous-but → preuve symbolique → lemme certifié → s'agrège au corpus". Cumul positif.

## Application immédiate (iter 229)

Itérer la boucle nouvelle pour obtenir au moins 2 nouveaux théorèmes :
- Étendre la descente certifiée à k = 22 ou 24.
- Démontrer formellement que la fraction de résidus couverts → 1 (Terras-style).
