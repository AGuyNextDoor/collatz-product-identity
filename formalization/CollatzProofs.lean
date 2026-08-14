/-
# CollatzProofs — root module.

`lake build` builds everything imported here. That is deliberately the
**kernel-checked mathematical core**: every module below compiles without
`sorry`, and none of them relies on `native_decide` for a mathematical result.

Not imported here, on purpose:

* `CollatzProofs.Exploratory` — the only module containing `sorry`
  (an unproved sketch, kept for documentation, cited by nothing).
* `CollatzProofs.VerifiedRange*`, `CollatzProofs.Blocks.*`,
  `CollatzProofs.CompositionalProof*`, `CollatzProofs.SymbolicResidueDescent`
  — finite-range verifications discharged by `native_decide`. These are
  **not kernel-checked**: `native_decide` trusts the Lean compiler and the
  evaluator, not just the kernel, so they carry a strictly weaker guarantee
  than the results below. They are also expensive (the `Blocks` cover
  [1, 10^8]). Build them explicitly, e.g.
  `lake build CollatzProofs.VerifiedRange10M`.

See README.md for the full status table.
-/
import CollatzProofs.Basic
import CollatzProofs.Identity
import CollatzProofs.CorrectionRatio
import CollatzProofs.OrbitalCalculus
import CollatzProofs.IrrationalLog
import CollatzProofs.SpectralIterated
import CollatzProofs.RigidityFromGap
import CollatzProofs.ConditionalReductions
