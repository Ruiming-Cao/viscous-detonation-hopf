import TailArc539Report
import TailArc540Report
import TailArc541Report
import TailArc542Report
import TailArc543Report
import TailArc544Report
import TailArc545Report
import TailArc546Report
import TailArc547Report
import TailArc548Report
import TailArc549Report
import TailArc550Report
import TailArc551Report
import TailArc552Report
import TailArc553Report
import TailArc554Report

namespace HopfSpec.VerifiedTail
open MixedReport
theorem block539 (j : Fin 16) :
    centerAt (batchIndex 75 (by decide) j) ∧ derivativeAt (batchIndex 75 (by decide) j) := by
  fin_cases j
  · exact TailArc539.physical
  · exact TailArc540.physical
  · exact TailArc541.physical
  · exact TailArc542.physical
  · exact TailArc543.physical
  · exact TailArc544.physical
  · exact TailArc545.physical
  · exact TailArc546.physical
  · exact TailArc547.physical
  · exact TailArc548.physical
  · exact TailArc549.physical
  · exact TailArc550.physical
  · exact TailArc551.physical
  · exact TailArc552.physical
  · exact TailArc553.physical
  · exact TailArc554.physical
#print axioms block539
end HopfSpec.VerifiedTail
