import TailArc555Report
import TailArc556Report
import TailArc557Report
import TailArc558Report
import TailArc559Report
import TailArc560Report
import TailArc561Report
import TailArc562Report
import TailArc563Report
import TailArc564Report
import TailArc565Report
import TailArc566Report
import TailArc567Report
import TailArc568Report
import TailArc569Report
import TailArc570Report

namespace HopfSpec.VerifiedTail
open MixedReport
theorem block555 (j : Fin 16) :
    centerAt (batchIndex 91 (by decide) j) ∧ derivativeAt (batchIndex 91 (by decide) j) := by
  fin_cases j
  · exact TailArc555.physical
  · exact TailArc556.physical
  · exact TailArc557.physical
  · exact TailArc558.physical
  · exact TailArc559.physical
  · exact TailArc560.physical
  · exact TailArc561.physical
  · exact TailArc562.physical
  · exact TailArc563.physical
  · exact TailArc564.physical
  · exact TailArc565.physical
  · exact TailArc566.physical
  · exact TailArc567.physical
  · exact TailArc568.physical
  · exact TailArc569.physical
  · exact TailArc570.physical
#print axioms block555
end HopfSpec.VerifiedTail
