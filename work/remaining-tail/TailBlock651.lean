import TailArc651Report
import TailArc652Report
import TailArc653Report
import TailArc654Report
import TailArc655Report
import TailArc656Report
import TailArc657Report
import TailArc658Report
import TailArc659Report
import TailArc660Report
import TailArc661Report
import TailArc662Report
import TailArc663Report
import TailArc664Report
import TailArc665Report
import TailArc666Report

namespace HopfSpec.VerifiedTail
open MixedReport
theorem block651 (j : Fin 16) :
    centerAt (batchIndex 187 (by decide) j) ∧ derivativeAt (batchIndex 187 (by decide) j) := by
  fin_cases j
  · exact TailArc651.physical
  · exact TailArc652.physical
  · exact TailArc653.physical
  · exact TailArc654.physical
  · exact TailArc655.physical
  · exact TailArc656.physical
  · exact TailArc657.physical
  · exact TailArc658.physical
  · exact TailArc659.physical
  · exact TailArc660.physical
  · exact TailArc661.physical
  · exact TailArc662.physical
  · exact TailArc663.physical
  · exact TailArc664.physical
  · exact TailArc665.physical
  · exact TailArc666.physical
#print axioms block651
end HopfSpec.VerifiedTail
