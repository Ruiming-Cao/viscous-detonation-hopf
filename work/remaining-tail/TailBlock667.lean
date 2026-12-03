import TailArc667Report
import TailArc668Report
import TailArc669Report
import TailArc670Report

namespace HopfSpec.VerifiedTail
open MixedReport
theorem block667 (j : Fin 4) :
    centerAt (batchIndex 203 (by decide) j) ∧ derivativeAt (batchIndex 203 (by decide) j) := by
  fin_cases j
  · exact TailArc667.physical
  · exact TailArc668.physical
  · exact TailArc669.physical
  · exact TailArc670.physical
#print axioms block667
end HopfSpec.VerifiedTail
