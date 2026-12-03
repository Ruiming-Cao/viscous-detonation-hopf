import TailArc635Report
import TailArc636Report
import TailArc637Report
import TailArc638Report
import TailArc639Report
import TailArc640Report
import TailArc641Report
import TailArc642Report
import TailArc643Report
import TailArc644Report
import TailArc645Report
import TailArc646Report
import TailArc647Report
import TailArc648Report
import TailArc649Report
import TailArc650Report

namespace HopfSpec.VerifiedTail
open MixedReport
theorem block635 (j : Fin 16) :
    centerAt (batchIndex 171 (by decide) j) ∧ derivativeAt (batchIndex 171 (by decide) j) := by
  fin_cases j
  · exact TailArc635.physical
  · exact TailArc636.physical
  · exact TailArc637.physical
  · exact TailArc638.physical
  · exact TailArc639.physical
  · exact TailArc640.physical
  · exact TailArc641.physical
  · exact TailArc642.physical
  · exact TailArc643.physical
  · exact TailArc644.physical
  · exact TailArc645.physical
  · exact TailArc646.physical
  · exact TailArc647.physical
  · exact TailArc648.physical
  · exact TailArc649.physical
  · exact TailArc650.physical
#print axioms block635
end HopfSpec.VerifiedTail
