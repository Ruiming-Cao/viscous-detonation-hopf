import Round2jCompose
import Round2jChecks

namespace HopfSpec.Round2jCertified
open Round2jArc Round2jChain

theorem center_four (i : Fin 4) : MixedReport.centerAt (index4 i) :=
  center_of_checks i (center_point i) (center_tube i)

theorem derivative_four (i : Fin 4) : MixedReport.derivativeAt (index4 i) :=
  derivative_of_checks i (variation_point i) (variation_tube i)

theorem four (i : Fin 4) : MixedReport.centerAt (index4 i) ∧ MixedReport.derivativeAt (index4 i) :=
  ⟨center_four i,derivative_four i⟩

#print axioms four
end HopfSpec.Round2jCertified
