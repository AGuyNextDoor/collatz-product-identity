# Skills suggérées pour la boucle Collatz

## 1. `/collatz-test` — Test parallèle massif

**Description** : lance un test parallèle sur un intervalle d'entiers et retourne les statistiques (max ratio, champion, distribution).

**Usage** :
```bash
/collatz-test --range "1,10^8" --metric "correction-ratio" --parallel 16
```

**Implementation** : wrapper autour de `tests/test_iter395_parallel.py` avec paramétrisation des args.

## 2. `/collatz-orbit n` — Trace détaillée d'une orbite

**Description** : Trace l'orbite de n avec toutes les quantités (cur, ν₂, ν₃, R, r, walk).

**Usage** :
```bash
/collatz-orbit 27
```

**Output** : tableau formaté + plot ASCII de l'évolution.

## 3. `/lean-build` — Build sécurisé du projet Lean

**Description** : build incrémental + vérification des sorrys restants.

**Usage** :
```bash
/lean-build [target]
```

**Implementation** :
```bash
cd /Users/martinvielvoye/syracure_proof/CollatzProofs
lake build [target]
grep -rn "^\s*sorry" *.lean
```

## 4. `/iter-search keyword` — Recherche dans le corpus

**Description** : query mes 400+ itérations par mot-clé/concept.

**Usage** :
```bash
/iter-search "Lyapunov"
/iter-search "Baker"
/iter-search "correction ratio"
```

**Implementation** : `grep -rn "keyword" iterations/`.

## 5. `/lemma-graph` — Visualisation des dépendances

**Description** : graph mermaid des relations entre lemmes/conjectures.

**Usage** :
```bash
/lemma-graph [conjecture-name]
```

**Implementation** : génère un sous-graph du DEPENDENCY_GRAPH.md.

## 6. `/conjecture-verify N` — Vérifier conjecture 395.1 jusqu'à N

**Description** : verification empirique de la conjecture 395.1 jusqu'à un entier N.

**Usage** :
```bash
/conjecture-verify 10^9
```

**Implementation** : étendu de `tests/test_iter395_parallel.py`.

## Setup recommandé

Ces skills peuvent être créés dans `~/.claude/skills/` avec un format Markdown comme :

```markdown
---
name: collatz-test
description: Run parallel Collatz tests
metadata:
  requires:
    bins: [python3]
---

# collatz-test

Args : --range, --metric, --parallel

Implementation : execute tests/test_iter395_parallel.py with given args.
```

## Skills déjà natives

Les skills suivantes existent et sont utiles :
- `Bash` : exécution shell directe
- `Write/Edit/Read` : manipulation de fichiers
- `WebSearch/WebFetch` : recherche web
- `Lean compilation` : via `lake build` (now operational)

Pas de besoin urgent de skills custom — les builtins couvrent l'essentiel.
