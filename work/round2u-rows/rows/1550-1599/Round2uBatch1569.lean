import Round2uBatch1569P0
import Round2uBatch1569P1
import Round2uBatch1569P2
import Round2uBatch1569P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1569S0N1536 : Budget r1569Packed 1569 r1569Den 0 1536 96 := @join r1569Packed 1569 r1569Den 0 768 768 48 48 r1569Part0 r1569Part1
private theorem r1569S1536N1172 : Budget r1569Packed 1569 r1569Den 1536 1172 1198 := @join r1569Packed 1569 r1569Den 1536 768 404 1173 25 r1569Part2 r1569Part3
private theorem r1569S0N2708 : Budget r1569Packed 1569 r1569Den 0 2708 1294 := @join r1569Packed 1569 r1569Den 0 1536 1172 96 1198 r1569S0N1536 r1569S1536N1172
theorem r1569 : (∑ j : Row, |coeff 1569 j|) ≤ 8/10^11 :=
  close_row 1569 (p:=r1569Packed) (d:=r1569Den) (b:=1294) r1569Bits r1569Scale (by decide) r1569S0N2708
#print axioms r1569
end HopfSpec.MixedReport.FrozenRows.RowBatch
