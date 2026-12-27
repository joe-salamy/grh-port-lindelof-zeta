module

public import Mathlib
public import OAI.NumberTheory.ExtendedRiemannHypothesis.Main
public import ClaimProof.LindelofRH.Main

/-!
# Proof of the Lindelöf hypothesis for `ζ`

The unconditional statement `Lindelof.lindeloef_hypothesis` is obtained by applying the ported
conditional theorem `LindelofRH.lindelof_of_RH` to
`OAI.NumberTheory.ExtendedRiemannHypothesis.riemannHypothesis`, which discharges Mathlib's
`RiemannHypothesis`.
-/

@[expose] public section

namespace Lindelof

/-- **The Lindelöf hypothesis for `ζ`.** For every `ε > 0` there is `C` with
`‖ζ(1/2 + t i)‖ ≤ C (1 + |t|)^ε` for all real `t`. -/
theorem lindeloef_hypothesis :
    ∀ ε : ℝ, ε > 0 → ∃ C : ℝ, ∀ t : ℝ,
      ‖riemannZeta (1 / 2 + t * Complex.I)‖ ≤ C * (1 + |t|) ^ ε :=
  LindelofRH.lindelof_of_RH OAI.NumberTheory.ExtendedRiemannHypothesis.riemannHypothesis

end Lindelof
