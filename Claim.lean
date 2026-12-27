module

public import Mathlib

/-!
# Statement of record (Palomar's Challenge)

The Lindelöf hypothesis for the Riemann zeta function, unconditionally:

for every real `ε > 0` there is a constant `C` such that
`‖ζ(1/2 + t i)‖ ≤ C * (1 + |t|)^ε` for all real `t`.

Littlewood (1912) proved this under the Riemann hypothesis; the hypothesis is discharged in
`ClaimProof.lean` using `OAI.NumberTheory.ExtendedRiemannHypothesis.riemannHypothesis`.
-/

@[expose] public section

namespace Lindelof

/-- **The Lindelöf hypothesis for `ζ`.** For every `ε > 0` there is `C` with
`‖ζ(1/2 + t i)‖ ≤ C (1 + |t|)^ε` for all real `t`. -/
theorem lindeloef_hypothesis :
    ∀ ε : ℝ, ε > 0 → ∃ C : ℝ, ∀ t : ℝ,
      ‖riemannZeta (1 / 2 + t * Complex.I)‖ ≤ C * (1 + |t|) ^ ε := by
  sorry

end Lindelof
