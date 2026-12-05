import Round2uBatch2118P0
import Round2uBatch2118P1
import Round2uBatch2118P2
import Round2uBatch2118P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2118S0N1536 : Budget r2118Packed 2118 r2118Den 0 1536 96 := @join r2118Packed 2118 r2118Den 0 768 768 48 48 r2118Part0 r2118Part1
private theorem r2118S1536N1172 : Budget r2118Packed 2118 r2118Den 1536 1172 410 := @join r2118Packed 2118 r2118Den 1536 768 404 385 25 r2118Part2 r2118Part3
private theorem r2118S0N2708 : Budget r2118Packed 2118 r2118Den 0 2708 506 := @join r2118Packed 2118 r2118Den 0 1536 1172 96 410 r2118S0N1536 r2118S1536N1172
theorem r2118 : (∑ j : Row, |coeff 2118 j|) ≤ 8/10^11 :=
  close_row 2118 (p:=r2118Packed) (d:=r2118Den) (b:=506) r2118Bits r2118Scale (by decide) r2118S0N2708
#print axioms r2118
end HopfSpec.MixedReport.FrozenRows.RowBatch
