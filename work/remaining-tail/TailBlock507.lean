import TailArc507Report
import TailArc508Report
import TailArc509Report
import TailArc510Report
import TailArc511Report
import TailArc512Report
import TailArc513Report
import TailArc514Report
import TailArc515Report
import TailArc516Report
import TailArc517Report
import TailArc518Report
import TailArc519Report
import TailArc520Report
import TailArc521Report
import TailArc522Report

namespace HopfSpec.VerifiedTail
open MixedReport
theorem block507 (j : Fin 16) :
    centerAt (batchIndex 43 (by decide) j) ∧ derivativeAt (batchIndex 43 (by decide) j) := by
  fin_cases j
  · exact TailArc507.physical
  · exact TailArc508.physical
  · exact TailArc509.physical
  · exact TailArc510.physical
  · exact TailArc511.physical
  · exact TailArc512.physical
  · exact TailArc513.physical
  · exact TailArc514.physical
  · exact TailArc515.physical
  · exact TailArc516.physical
  · exact TailArc517.physical
  · exact TailArc518.physical
  · exact TailArc519.physical
  · exact TailArc520.physical
  · exact TailArc521.physical
  · exact TailArc522.physical
#print axioms block507
end HopfSpec.VerifiedTail
