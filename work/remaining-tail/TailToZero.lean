import Round2nResult
import TailBlock507
import TailBlock523
import TailBlock539
import TailBlock555
import TailBlock571
import TailBlock587
import TailBlock603
import TailBlock619
import TailBlock635
import TailBlock651
import TailBlock667

namespace HopfSpec.VerifiedTail
open MixedReport PhysicalMatching FrozenMatching LeftArc.WeightedBatch

theorem next32 (j : Fin 32) :
    centerAt (batchIndex 43 (by decide) j) ∧ derivativeAt (batchIndex 43 (by decide) j) :=
  join_reports (P:=fun i => centerAt i ∧ derivativeAt i) (a:=43) (m:=16) (n:=16)
    (by decide) block507 block523 j

theorem next48 (j : Fin 48) :
    centerAt (batchIndex 43 (by decide) j) ∧ derivativeAt (batchIndex 43 (by decide) j) :=
  join_reports (P:=fun i => centerAt i ∧ derivativeAt i) (a:=43) (m:=32) (n:=16)
    (by decide) next32 block539 j

theorem next64 (j : Fin 64) :
    centerAt (batchIndex 43 (by decide) j) ∧ derivativeAt (batchIndex 43 (by decide) j) :=
  join_reports (P:=fun i => centerAt i ∧ derivativeAt i) (a:=43) (m:=48) (n:=16)
    (by decide) next48 block555 j

theorem next80 (j : Fin 80) :
    centerAt (batchIndex 43 (by decide) j) ∧ derivativeAt (batchIndex 43 (by decide) j) :=
  join_reports (P:=fun i => centerAt i ∧ derivativeAt i) (a:=43) (m:=64) (n:=16)
    (by decide) next64 block571 j

theorem next96 (j : Fin 96) :
    centerAt (batchIndex 43 (by decide) j) ∧ derivativeAt (batchIndex 43 (by decide) j) :=
  join_reports (P:=fun i => centerAt i ∧ derivativeAt i) (a:=43) (m:=80) (n:=16)
    (by decide) next80 block587 j

theorem next112 (j : Fin 112) :
    centerAt (batchIndex 43 (by decide) j) ∧ derivativeAt (batchIndex 43 (by decide) j) :=
  join_reports (P:=fun i => centerAt i ∧ derivativeAt i) (a:=43) (m:=96) (n:=16)
    (by decide) next96 block603 j

theorem next128 (j : Fin 128) :
    centerAt (batchIndex 43 (by decide) j) ∧ derivativeAt (batchIndex 43 (by decide) j) :=
  join_reports (P:=fun i => centerAt i ∧ derivativeAt i) (a:=43) (m:=112) (n:=16)
    (by decide) next112 block619 j

theorem next144 (j : Fin 144) :
    centerAt (batchIndex 43 (by decide) j) ∧ derivativeAt (batchIndex 43 (by decide) j) :=
  join_reports (P:=fun i => centerAt i ∧ derivativeAt i) (a:=43) (m:=128) (n:=16)
    (by decide) next128 block635 j

theorem next160 (j : Fin 160) :
    centerAt (batchIndex 43 (by decide) j) ∧ derivativeAt (batchIndex 43 (by decide) j) :=
  join_reports (P:=fun i => centerAt i ∧ derivativeAt i) (a:=43) (m:=144) (n:=16)
    (by decide) next144 block651 j

theorem next164 (j : Fin 164) :
    centerAt (batchIndex 43 (by decide) j) ∧ derivativeAt (batchIndex 43 (by decide) j) :=
  join_reports (P:=fun i => centerAt i ∧ derivativeAt i) (a:=43) (m:=160) (n:=4)
    (by decide) next160 block667 j

theorem to_zero_center (q : Row) :
    |prefixJumps endpoint TransitionMatching.archivedCenters q| / (rowWeight q : ℝ) ≤ 432078/10^6 :=
  center_after_43 (fun j => (next164 j).1) q

theorem to_zero_derivative {p : NodeArray} (hp : oldBoxes p) (ht : tailBoxes p)
    (v : NodeArray) (hv : unitDirections v) (q : Row) :
    |fderiv ℝ (prefixJumps endpoint) p v q-prefixTrial v q|/(rowWeight q:ℝ) ≤ 103422/10^6 :=
  derivative_after_43 (fun j => (next164 j).2) hp ht v hv q

theorem to_zero_secant (p v : NodeArray) (hv : unitDirections v) {s : ℝ} (hs : 0 ≤ s)
    (hp : oldBoxes p ∧ tailBoxes p) (hy : oldBoxes (p+s • v) ∧ tailBoxes (p+s • v)) (q : Row) :
    |prefixJumps endpoint (p+s • v) q-prefixJumps endpoint p q-s*prefixTrial v q|/(rowWeight q:ℝ)
      ≤ s*(103422/10^6) :=
  secant_after_43 (fun j => (next164 j).2) p v hv hs hp hy q

#print axioms next164
#print axioms to_zero_center
#print axioms to_zero_derivative
#print axioms to_zero_secant
end HopfSpec.VerifiedTail
