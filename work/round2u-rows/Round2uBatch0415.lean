import Round2uBatch0415P0
import Round2uBatch0415P1
import Round2uBatch0415P2
import Round2uBatch0415P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0415S0N1536 : Budget r0415Packed 415 r0415Den 0 1536 1168 := @join r0415Packed 415 r0415Den 0 768 768 410 758 r0415Part0 r0415Part1
private theorem r0415S1536N1172 : Budget r0415Packed 415 r0415Den 1536 1172 800 := @join r0415Packed 415 r0415Den 1536 768 404 775 25 r0415Part2 r0415Part3
private theorem r0415S0N2708 : Budget r0415Packed 415 r0415Den 0 2708 1968 := @join r0415Packed 415 r0415Den 0 1536 1172 1168 800 r0415S0N1536 r0415S1536N1172
theorem r0415 : (∑ j : Row, |coeff 415 j|) ≤ 8/10^11 :=
  close_row 415 (p:=r0415Packed) (d:=r0415Den) (b:=1968) r0415Bits r0415Scale (by decide) r0415S0N2708
#print axioms r0415
end HopfSpec.MixedReport.FrozenRows.RowBatch
