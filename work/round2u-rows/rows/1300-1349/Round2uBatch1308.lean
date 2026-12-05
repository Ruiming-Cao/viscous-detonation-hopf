import Round2uBatch1308P0
import Round2uBatch1308P1
import Round2uBatch1308P2
import Round2uBatch1308P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1308S0N1536 : Budget r1308Packed 1308 r1308Den 0 1536 271 := @join r1308Packed 1308 r1308Den 0 768 768 48 223 r1308Part0 r1308Part1
private theorem r1308S1536N1172 : Budget r1308Packed 1308 r1308Den 1536 1172 624 := @join r1308Packed 1308 r1308Den 1536 768 404 599 25 r1308Part2 r1308Part3
private theorem r1308S0N2708 : Budget r1308Packed 1308 r1308Den 0 2708 895 := @join r1308Packed 1308 r1308Den 0 1536 1172 271 624 r1308S0N1536 r1308S1536N1172
theorem r1308 : (∑ j : Row, |coeff 1308 j|) ≤ 8/10^11 :=
  close_row 1308 (p:=r1308Packed) (d:=r1308Den) (b:=895) r1308Bits r1308Scale (by decide) r1308S0N2708
#print axioms r1308
end HopfSpec.MixedReport.FrozenRows.RowBatch
