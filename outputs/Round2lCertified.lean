import Round2lCertifiedArc0
import Round2lCertifiedArc1
import Round2lCertifiedArc2
import Round2lCertifiedArc3
import Round2lCertifiedArc4
import Round2lCertifiedArc5
import Round2lCertifiedArc6
import Round2lCertifiedArc7
import Round2lCertifiedArc8
import Round2lCertifiedArc9
import Round2lCertifiedArc10
import Round2lCertifiedArc11

namespace HopfSpec.Round2lCertified
open Round2lArc MixedReport

theorem twelve (i : Fin 12) : centerAt (index12 i) ∧ derivativeAt (index12 i) := by
  fin_cases i
  · exact arc0
  · exact arc1
  · exact arc2
  · exact arc3
  · exact arc4
  · exact arc5
  · exact arc6
  · exact arc7
  · exact arc8
  · exact arc9
  · exact arc10
  · exact arc11

#print axioms twelve
end HopfSpec.Round2lCertified
