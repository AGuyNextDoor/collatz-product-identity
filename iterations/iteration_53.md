# Itération 53 — Conjugaison à un automorphisme du tore

## Tentative

T₂ étendu à ℤ_2 est conjugué au shift σ (itération 06). Le shift sur ℤ_2 est lui-même conjugué à un automorphisme du tore ℝ/ℤ via la fraction binaire. Donc T₂ se transporte en une dynamique sur le cercle.

Calcul : Q : ℤ_2 → ℤ_2 (parity vector), puis Q(x) = Σ q_i 2^i interprété comme 0.q_0 q_1 q_2 ... en base 2, donne un élément de [0, 1]. T_2 devient le shift binaire 0.q_0 q_1 ... → 0.q_1 q_2 ..., qui est ×2 mod 1.

Donc T₂ est conjugué à x ↦ 2x mod 1 sur le cercle.

## Conséquence

x ↦ 2x mod 1 est ergodique (théorème classique). C'est encore la mesure de Lebesgue, et l'orbite presque-tout x devient équidistribuée. **Aucune amélioration** sur "tout n".

## Verdict : ÉCHEC

Le ×2 mod 1 sur le cercle est ergodique mais cela ne ferme pas Collatz pour la même raison que iter 03/06.
