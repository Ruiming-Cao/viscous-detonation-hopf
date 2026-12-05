import Round2uBatch1137P0
import Round2uBatch1137P1
import Round2uBatch1137P2
import Round2uBatch1137P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1137S0N1536 : Budget r1137Packed 1137 r1137Den 0 1536 853 := @join r1137Packed 1137 r1137Den 0 768 768 48 805 r1137Part0 r1137Part1
private theorem r1137S1536N1172 : Budget r1137Packed 1137 r1137Den 1536 1172 1490 := @join r1137Packed 1137 r1137Den 1536 768 404 1465 25 r1137Part2 r1137Part3
private theorem r1137S0N2708 : Budget r1137Packed 1137 r1137Den 0 2708 2343 := @join r1137Packed 1137 r1137Den 0 1536 1172 853 1490 r1137S0N1536 r1137S1536N1172
theorem r1137 : (∑ j : Row, |coeff 1137 j|) ≤ 8/10^11 :=
  close_row 1137 (p:=r1137Packed) (d:=r1137Den) (b:=2343) r1137Bits r1137Scale (by decide) r1137S0N2708
#print axioms r1137
end HopfSpec.MixedReport.FrozenRows.RowBatch
