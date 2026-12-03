import Round2hTraceSums0
import Round2hTraceSums1
import Round2hTraceSums2
import Round2hTraceSums3
namespace HopfSpec.Round2hTrace
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem center_sums (s : Fin 32) : ∀ k : Fin 4, sumPass centerRows centerCoeffs 22 s.val k.val=true := by
  fin_cases s
  · exact centerSum0
  · exact centerSum1
  · exact centerSum2
  · exact centerSum3
  · exact centerSum4
  · exact centerSum5
  · exact centerSum6
  · exact centerSum7
  · exact centerSum8
  · exact centerSum9
  · exact centerSum10
  · exact centerSum11
  · exact centerSum12
  · exact centerSum13
  · exact centerSum14
  · exact centerSum15
  · exact centerSum16
  · exact centerSum17
  · exact centerSum18
  · exact centerSum19
  · exact centerSum20
  · exact centerSum21
  · exact centerSum22
  · exact centerSum23
  · exact centerSum24
  · exact centerSum25
  · exact centerSum26
  · exact centerSum27
  · exact centerSum28
  · exact centerSum29
  · exact centerSum30
  · exact centerSum31
#print axioms center_sums
theorem tangent_sums (s : Fin 32) : ∀ k : Fin 20, sumPass tangentRows tangentCoeffs 18 s.val k.val=true := by
  fin_cases s
  · exact tangentSum0
  · exact tangentSum1
  · exact tangentSum2
  · exact tangentSum3
  · exact tangentSum4
  · exact tangentSum5
  · exact tangentSum6
  · exact tangentSum7
  · exact tangentSum8
  · exact tangentSum9
  · exact tangentSum10
  · exact tangentSum11
  · exact tangentSum12
  · exact tangentSum13
  · exact tangentSum14
  · exact tangentSum15
  · exact tangentSum16
  · exact tangentSum17
  · exact tangentSum18
  · exact tangentSum19
  · exact tangentSum20
  · exact tangentSum21
  · exact tangentSum22
  · exact tangentSum23
  · exact tangentSum24
  · exact tangentSum25
  · exact tangentSum26
  · exact tangentSum27
  · exact tangentSum28
  · exact tangentSum29
  · exact tangentSum30
  · exact tangentSum31
#print axioms tangent_sums
end HopfSpec.Round2hTrace
