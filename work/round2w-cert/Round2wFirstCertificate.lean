import Round2tPanels
import Round2vGenericSecant
import Round2vColdSecantSound

noncomputable section
open Set Metric
namespace HopfSpec.HotPoly
open TransitionNodes Round2sNodes VolumeFlow MixedReport

structure FirstOffsetCertificate (l : Fin 4) (p : Fin 16 → Curve) : Prop where
  data : ∀ j, DataOK (p j)
  activation : ∀ j t, t∈Icc 0 (1/64:ℝ) →
    |value (p j).e t-ignition leftParam ((point (p j) t) 1)|≤1/10^25
  links : ∀ j : Fin 15, ∀ k : Fin 4,
    |endpointQ (p j.castSucc) 1 k-endpointQ (p j.succ) (-1) k|≤(1/10^32:ℚ)
  entry : entryOK 0 (fun k => endpointQ (p 0) (-1) k-(if k=l then 1/10^10 else 0))
  exit : ∀ k, |endpointQ (p 15) 1 k-endpointQ (panel 15) 1 k-(1/10^10)*rawBlock 320 k l|≤1/10^16

theorem first_radius :
    (1/10^10:ℚ)≤radius (tailNode 0) ∧ radius (tailNode 0)≤101/10^12 := by decide +kernel

end HopfSpec.HotPoly
