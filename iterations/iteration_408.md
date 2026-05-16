# Itération 408 — Vérification Lean : la plage explosée à 10⁶

## Théorèmes Lean prouvés cette itération

```lean
collatz_verified_10000  : ∀ n ∈ [1, 10000], reachesOneIn n 500 = true
collatz_verified_100000 : ∀ n ∈ [1, 100000], reachesOneIn n 1000 = true
collatz_verified_1M     : ∀ n ∈ [1, 1000000], reachesOneIn n 2000 = true
```

**Tous prouvés par native_decide.** Build times :
- 10K : 1.9s
- 100K : 4.5s
- **1M : 37s**

Lancé en background : 10M (prédit ~10 min).

## Note méthodologique : native_decide vs decide

- `decide` : kernel Lean évalue. Sûr mais lent. Échoue à 10K déjà sans maxRecDepth élevé.
- `native_decide` : compile en C natif et évalue. Plus rapide mais ajoute le compilateur Lean au trusted base.

Pour Mathlib, `decide` est préféré. Pour mon usage personnel, `native_decide` est acceptable.

## État cumulé

| Plage Lean machine-vérifiée | Statut |
|----|----|
| [1, 100] | ✅ Prouvée (decide standard) |
| [1, 1000] | ✅ Prouvée (native_decide) |
| [1, 10000] | ✅ Prouvée (native_decide) |
| [1, 100000] | ✅ Prouvée (native_decide) |
| [1, 1000000] | ✅ Prouvée (native_decide, 37s) |
| [1, 10⁷] | 🔄 En cours (background) |
| [1, 10⁸] | Possible mais long (~2h) |
| [1, 2⁶⁸] | Roosendaal, externe non-Lean-prouvé |

## Cumul

- 27 lemmes/conjectures
- 22 idées originales
- **25 théorèmes Lean prouvés** (avec collatz_verified_10000, 100000, 1M)
- 3 sorrys de Janik subsumés
- **Plage [1, 10⁶] Lean machine-prouvée**
- 10^8 entiers testés numériquement (Conjecture 395.1)
- Couverture symbolique 100 % [2, 2^68] + 98.81 % asymp

## Limite de native_decide

L'approche par énumération native_decide a une limite naturelle. Pour franchir 10⁸ il faudrait :
- Soit du compute massif (jours sur M4 Max).
- Soit une **preuve symbolique en Lean** (porter mon certificat résiduel iter 226).

L'option symbolique est plus mathématiquement intéressante mais demande plus de formalisation.
