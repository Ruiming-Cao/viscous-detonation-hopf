import Round2uBatch1621P0
import Round2uBatch1621P1
import Round2uBatch1621P2
import Round2uBatch1621P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1621S0N1536 : Budget r1621Packed 1621 r1621Den 0 1536 96 := @join r1621Packed 1621 r1621Den 0 768 768 48 48 r1621Part0 r1621Part1
private theorem r1621S1536N1172 : Budget r1621Packed 1621 r1621Den 1536 1172 1228 := @join r1621Packed 1621 r1621Den 1536 768 404 1203 25 r1621Part2 r1621Part3
private theorem r1621S0N2708 : Budget r1621Packed 1621 r1621Den 0 2708 1324 := @join r1621Packed 1621 r1621Den 0 1536 1172 96 1228 r1621S0N1536 r1621S1536N1172
theorem r1621 : (∑ j : Row, |coeff 1621 j|) ≤ 8/10^11 :=
  close_row 1621 (p:=r1621Packed) (d:=r1621Den) (b:=1324) r1621Bits r1621Scale (by decide) r1621S0N2708
#print axioms r1621
end HopfSpec.MixedReport.FrozenRows.RowBatch
