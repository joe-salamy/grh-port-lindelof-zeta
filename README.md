# The Lindelöf hypothesis from the Riemann hypothesis — unconditional Lean port

## Target

The paper's theorem is Littlewood's 1912 result (Titchmarsh, *The Theory of the Riemann Zeta
Function*, §14.2): the Riemann hypothesis implies the Lindelöf hypothesis for `ζ`, i.e.

> for every real `ε > 0` there is `C > 0` such that `‖ζ(1/2 + t i)‖ ≤ C (1 + |t|)^ε` for all
> real `t`.

`Claim.lean` states this **unconditionally** as `Lindelof.lindeloef_hypothesis`, with no
RH/GRH/ERH hypothesis.

## How the hypothesis is discharged

Ported from Mark Vladimir Prizmic's repository
[`markprizmic1-source/lindelof-rh-lean`](https://github.com/markprizmic1-source/lindelof-rh-lean)
at commit `3c597f5e78ea099d6c3e5ab3c1d7fde87ad4b03d` (MIT licence, kept in
`ClaimProof/LICENSE-lindelof-rh-lean` and `ClaimProof/NOTICE-lindelof-rh-lean`). That repository
proves `Lindelof.lindeloef_hypothesis_of_riemannHypothesis (hRH : RiemannHypothesis)`.

The hypothesis `hRH : RiemannHypothesis` (Mathlib's formulation) is discharged in
`ClaimProof.lean` by `OAI.NumberTheory.ExtendedRiemannHypothesis.riemannHypothesis` from the
`Artin` package (`artin-lean`), an unconditional proof of Mathlib's `RiemannHypothesis`.

The ported proof lives in `ClaimProof/LindelofRH/`:

* `Eta.lean`: the alternating zeta function `η(s) = (1 - 2^(1-s)) ζ(s)` and `‖η(s)‖ ≤ K‖s‖`
  for `Re s ≥ 1/10`;
* `Crude.lean`: `‖ζ(s)‖ ≤ C (Im s + 5)` for `1/4 ≤ Re s ≤ 4`, `Im s ≥ 2`;
* `ThreeCircles.lean`: Hadamard's three circles theorem and holomorphic logarithms on discs;
* `Bounds.lean`: bounds for `log ζ` to the right of the critical line, under RH;
* `Main.lean`: the Lindelöf bound under RH, `LindelofRH.lindelof_of_RH`.

The only changes to the ported files are the import rewriting `LindelofRH.*` →
`ClaimProof.LindelofRH.*`; the statements and proofs are the original author's.
`ClaimProof.lean` then applies `LindelofRH.lindelof_of_RH` to
`OAI.NumberTheory.ExtendedRiemannHypothesis.riemannHypothesis`.

## Statement note

The source repository notes that its conclusion is the AIM problem list Problem 7 statement
`lindeloef_hypothesis` with the type of `ε` written out as `ℝ` (in the AIM file the untyped binder
`∀ ε > 0` elaborates `ε` as a natural number, asking only for `ε = 1, 2, 3, …`). We state the
real-`ε` version, as in the source repository.

## Provenance

The conditional argument is ported from https://github.com/markprizmic1-source/lindelof-rh-lean at commit 3c597f5e78ea099d6c3e5ab3c1d7fde87ad4b03d. Taken (MIT, Mark Vladimir Prizmic): the five modules Eta, Crude, ThreeCircles, Bounds and Main of LindelofRH, now in ClaimProof/LindelofRH. Compared with that commit, the only changes are import paths rewritten from LindelofRH.* to ClaimProof.LindelofRH.*; the licence text is identical. The final statement is the source's lindeloef_hypothesis_of_riemannHypothesis without its hypothesis hRH, which ClaimProof.lean supplies from artin-lean. Eta.lean says its lemmas come from the same author's markprizmic1-source/oeis-conjecture-proofs, branch palomar-density-hypothesis. Its licence and notices are in `ClaimProof/`.
