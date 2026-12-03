import TailArc523Report
import TailArc524Report
import TailArc525Report
import TailArc526Report
import TailArc527Report
import TailArc528Report
import TailArc529Report
import TailArc530Report
import TailArc531Report
import TailArc532Report
import TailArc533Report
import TailArc534Report
import TailArc535Report
import TailArc536Report
import TailArc537Report
import TailArc538Report

namespace HopfSpec.VerifiedTail
open MixedReport
theorem block523 (j : Fin 16) :
    centerAt (batchIndex 59 (by decide) j) ∧ derivativeAt (batchIndex 59 (by decide) j) := by
  fin_cases j
  · exact TailArc523.physical
  · exact TailArc524.physical
  · exact TailArc525.physical
  · exact TailArc526.physical
  · exact TailArc527.physical
  · exact TailArc528.physical
  · exact TailArc529.physical
  · exact TailArc530.physical
  · exact TailArc531.physical
  · exact TailArc532.physical
  · exact TailArc533.physical
  · exact TailArc534.physical
  · exact TailArc535.physical
  · exact TailArc536.physical
  · exact TailArc537.physical
  · exact TailArc538.physical
#print axioms block523
end HopfSpec.VerifiedTail
