import Round2kCompose
import Round2kChecks

namespace HopfSpec.Round2kCertified
open Round2kArc

theorem center_seven (i : Fin 7) : MixedReport.centerAt (index7 i) :=
  center_of_checks i (center_point i) (center_tube i)

theorem derivative_seven (i : Fin 7) : MixedReport.derivativeAt (index7 i) :=
  derivative_of_checks i (variation_point i) (variation_tube i)

theorem seven (i : Fin 7) : MixedReport.centerAt (index7 i) ∧ MixedReport.derivativeAt (index7 i) :=
  ⟨center_seven i,derivative_seven i⟩

#print axioms seven
end HopfSpec.Round2kCertified

