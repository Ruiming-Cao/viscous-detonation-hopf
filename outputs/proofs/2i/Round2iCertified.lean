import Round2iChecks
import Round2iCompose

noncomputable section
open Set
namespace HopfSpec.Round2iCertified
open Round2iArc Round2hTaylor Round2iChain PhysicalMatching

/-- All 32 physical flow-and-variation substeps starting from the entire final frozen entrance box. -/
theorem passages (s : Fin 32) : Pass s :=
  passage_from_checks s (checked_point s) (checked_tube s)

/-- Sixteen signed error intervals for the ambient endpoint Jacobian, at every point
of the frozen entrance box of the last physical shooting segment. -/
theorem last_variation (x : ProfilePoint) (hx : wholeBox 255 x) (k j : Fin 4) :
    matrixError (fderiv ℝ endpoint x) 255 k j∈
      Icc (QuadraticReport.vLo 255 k j:ℝ) (QuadraticReport.vHi 255 k j:ℝ) :=
  final_report passages x hx k j

#print axioms passages
#print axioms last_variation
end HopfSpec.Round2iCertified

