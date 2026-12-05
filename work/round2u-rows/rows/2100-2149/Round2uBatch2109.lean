import Round2uBatch2109P0
import Round2uBatch2109P1
import Round2uBatch2109P2
import Round2uBatch2109P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2109S0N1536 : Budget r2109Packed 2109 r2109Den 0 1536 96 := @join r2109Packed 2109 r2109Den 0 768 768 48 48 r2109Part0 r2109Part1
private theorem r2109S1536N1172 : Budget r2109Packed 2109 r2109Den 1536 1172 274 := @join r2109Packed 2109 r2109Den 1536 768 404 249 25 r2109Part2 r2109Part3
private theorem r2109S0N2708 : Budget r2109Packed 2109 r2109Den 0 2708 370 := @join r2109Packed 2109 r2109Den 0 1536 1172 96 274 r2109S0N1536 r2109S1536N1172
theorem r2109 : (∑ j : Row, |coeff 2109 j|) ≤ 8/10^11 :=
  close_row 2109 (p:=r2109Packed) (d:=r2109Den) (b:=370) r2109Bits r2109Scale (by decide) r2109S0N2708
#print axioms r2109
end HopfSpec.MixedReport.FrozenRows.RowBatch
