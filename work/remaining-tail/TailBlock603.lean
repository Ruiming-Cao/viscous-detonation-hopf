import TailArc603Report
import TailArc604Report
import TailArc605Report
import TailArc606Report
import TailArc607Report
import TailArc608Report
import TailArc609Report
import TailArc610Report
import TailArc611Report
import TailArc612Report
import TailArc613Report
import TailArc614Report
import TailArc615Report
import TailArc616Report
import TailArc617Report
import TailArc618Report

namespace HopfSpec.VerifiedTail
open MixedReport
theorem block603 (j : Fin 16) :
    centerAt (batchIndex 139 (by decide) j) ∧ derivativeAt (batchIndex 139 (by decide) j) := by
  fin_cases j
  · exact TailArc603.physical
  · exact TailArc604.physical
  · exact TailArc605.physical
  · exact TailArc606.physical
  · exact TailArc607.physical
  · exact TailArc608.physical
  · exact TailArc609.physical
  · exact TailArc610.physical
  · exact TailArc611.physical
  · exact TailArc612.physical
  · exact TailArc613.physical
  · exact TailArc614.physical
  · exact TailArc615.physical
  · exact TailArc616.physical
  · exact TailArc617.physical
  · exact TailArc618.physical
#print axioms block603
end HopfSpec.VerifiedTail
