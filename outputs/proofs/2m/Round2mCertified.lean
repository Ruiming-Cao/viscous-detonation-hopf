import Round2mCertifiedArc0
import Round2mCertifiedArc1
import Round2mCertifiedArc2
import Round2mCertifiedArc3
import Round2mCertifiedArc4
import Round2mCertifiedArc5
import Round2mCertifiedArc6
import Round2mCertifiedArc7
import Round2mCertifiedArc8
import Round2mCertifiedArc9
import Round2mCertifiedArc10
import Round2mCertifiedArc11
import Round2mCertifiedArc12
import Round2mCertifiedArc13
import Round2mCertifiedArc14
import Round2mCertifiedArc15
import Round2mCertifiedArc16
import Round2mCertifiedArc17

namespace HopfSpec.Round2mCertified
open Round2mArc MixedReport

theorem eighteen (i : Fin 18) : centerAt (index18 i) ∧ derivativeAt (index18 i) := by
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
  · exact arc12
  · exact arc13
  · exact arc14
  · exact arc15
  · exact arc16
  · exact arc17

#print axioms eighteen
end HopfSpec.Round2mCertified
