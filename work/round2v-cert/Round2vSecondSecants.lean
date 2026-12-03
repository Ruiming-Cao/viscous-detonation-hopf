import Round2vOffset10
import Round2vOffset11
import Round2vOffset12
import Round2vOffset13
import Round2vColdSecantSound
noncomputable section
namespace HopfSpec.VolumeFlow.Cold
open ColdPoly MixedReport PhysicalMatching

def secondOffsets : Fin 4 → Curve := ![p10,p11,p12,p13]
theorem second_offset_checks (l : Fin 4) : localCheck (secondOffsets l) ∧
    tail_secant_entrance 0 l (secondOffsets l) ∧ tail_secant_exit 0 l (secondOffsets l) := by
  fin_cases l
  · exact ⟨p10_data,p10_in,p10_out⟩
  · exact ⟨p11_data,p11_in,p11_out⟩
  · exact ⟨p12_data,p12_in,p12_out⟩
  · exact ⟨p13_data,p13_in,p13_out⟩

/-- Four actual forward secants at the center of segment 673. -/
theorem second_secants (k l : Fin 4) :
    let φ:=physicalEndpoints (fourArc 1)
    let x:=nodes 0 (fourArc 1).castSucc
    |(φ (x+(1/10^10:ℝ) • axis l) k-φ x k)/(1/10^10)-finalBlock 1 k l|≤102/10^11 := by
  obtain ⟨hc,hi,he⟩ := second_offset_checks l
  exact tail_secant_sound 0 l _ hc hi he k
end HopfSpec.VolumeFlow.Cold
