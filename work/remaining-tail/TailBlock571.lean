import TailArc571Report
import TailArc572Report
import TailArc573Report
import TailArc574Report
import TailArc575Report
import TailArc576Report
import TailArc577Report
import TailArc578Report
import TailArc579Report
import TailArc580Report
import TailArc581Report
import TailArc582Report
import TailArc583Report
import TailArc584Report
import TailArc585Report
import TailArc586Report

namespace HopfSpec.VerifiedTail
open MixedReport
theorem block571 (j : Fin 16) :
    centerAt (batchIndex 107 (by decide) j) ∧ derivativeAt (batchIndex 107 (by decide) j) := by
  fin_cases j
  · exact TailArc571.physical
  · exact TailArc572.physical
  · exact TailArc573.physical
  · exact TailArc574.physical
  · exact TailArc575.physical
  · exact TailArc576.physical
  · exact TailArc577.physical
  · exact TailArc578.physical
  · exact TailArc579.physical
  · exact TailArc580.physical
  · exact TailArc581.physical
  · exact TailArc582.physical
  · exact TailArc583.physical
  · exact TailArc584.physical
  · exact TailArc585.physical
  · exact TailArc586.physical
#print axioms block571
end HopfSpec.VerifiedTail
