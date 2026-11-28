import RequestProject.POVM
import Lean.Util.CollectAxioms

/-! Isolated audit of the polarization step from the Aristotle return. -/
#print axioms POVM.agree_of_diagMeasure_eq

open Lean in
run_cmd do
  let allowed := [``propext, ``Classical.choice, ``Quot.sound]
  let axioms ← collectAxioms ``POVM.agree_of_diagMeasure_eq
  for ax in axioms do
    unless allowed.contains ax do
      throwError "Unexpected axiom in the polarization theorem: {ax}"
