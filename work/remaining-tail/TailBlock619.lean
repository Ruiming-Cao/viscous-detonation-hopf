import TailArc619Report
import TailArc620Report
import TailArc621Report
import TailArc622Report
import TailArc623Report
import TailArc624Report
import TailArc625Report
import TailArc626Report
import TailArc627Report
import TailArc628Report
import TailArc629Report
import TailArc630Report
import TailArc631Report
import TailArc632Report
import TailArc633Report
import TailArc634Report

namespace HopfSpec.VerifiedTail
open MixedReport
theorem block619 (j : Fin 16) :
    centerAt (batchIndex 155 (by decide) j) ∧ derivativeAt (batchIndex 155 (by decide) j) := by
  fin_cases j
  · exact TailArc619.physical
  · exact TailArc620.physical
  · exact TailArc621.physical
  · exact TailArc622.physical
  · exact TailArc623.physical
  · exact TailArc624.physical
  · exact TailArc625.physical
  · exact TailArc626.physical
  · exact TailArc627.physical
  · exact TailArc628.physical
  · exact TailArc629.physical
  · exact TailArc630.physical
  · exact TailArc631.physical
  · exact TailArc632.physical
  · exact TailArc633.physical
  · exact TailArc634.physical
#print axioms block619
end HopfSpec.VerifiedTail
