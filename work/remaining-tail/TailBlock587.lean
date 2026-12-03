import TailArc587Report
import TailArc588Report
import TailArc589Report
import TailArc590Report
import TailArc591Report
import TailArc592Report
import TailArc593Report
import TailArc594Report
import TailArc595Report
import TailArc596Report
import TailArc597Report
import TailArc598Report
import TailArc599Report
import TailArc600Report
import TailArc601Report
import TailArc602Report

namespace HopfSpec.VerifiedTail
open MixedReport
theorem block587 (j : Fin 16) :
    centerAt (batchIndex 123 (by decide) j) ∧ derivativeAt (batchIndex 123 (by decide) j) := by
  fin_cases j
  · exact TailArc587.physical
  · exact TailArc588.physical
  · exact TailArc589.physical
  · exact TailArc590.physical
  · exact TailArc591.physical
  · exact TailArc592.physical
  · exact TailArc593.physical
  · exact TailArc594.physical
  · exact TailArc595.physical
  · exact TailArc596.physical
  · exact TailArc597.physical
  · exact TailArc598.physical
  · exact TailArc599.physical
  · exact TailArc600.physical
  · exact TailArc601.physical
  · exact TailArc602.physical
#print axioms block587
end HopfSpec.VerifiedTail
