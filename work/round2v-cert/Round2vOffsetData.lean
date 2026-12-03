import Round2vOffset20
import Round2vOffset21
import Round2vOffset22
import Round2vOffset23
import Round2vOffset30
import Round2vOffset31
import Round2vOffset32
import Round2vOffset33
import Round2vColdSecantSound
noncomputable section
namespace HopfSpec.VolumeFlow.Cold
open ColdPoly MixedReport
def offsetCurve : Fin 2 → Fin 4 → Curve := ![![p20,p21,p22,p23],![p30,p31,p32,p33]]
theorem offset_checks (i : Fin 2) (l : Fin 4) : localCheck (offsetCurve i l) ∧ secant_entrance i l (offsetCurve i l) ∧ secant_exit i l (offsetCurve i l) := by
  fin_cases i <;> fin_cases l
  · exact ⟨p20_data,p20_in,p20_out⟩
  · exact ⟨p21_data,p21_in,p21_out⟩
  · exact ⟨p22_data,p22_in,p22_out⟩
  · exact ⟨p23_data,p23_in,p23_out⟩
  · exact ⟨p30_data,p30_in,p30_out⟩
  · exact ⟨p31_data,p31_in,p31_out⟩
  · exact ⟨p32_data,p32_in,p32_out⟩
  · exact ⟨p33_data,p33_in,p33_out⟩
end HopfSpec.VolumeFlow.Cold
