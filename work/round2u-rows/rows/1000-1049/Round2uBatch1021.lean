import Round2uBatch1021P0
import Round2uBatch1021P1
import Round2uBatch1021P2
import Round2uBatch1021P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1021S0N1536 : Budget r1021Packed 1021 r1021Den 0 1536 1011 := @join r1021Packed 1021 r1021Den 0 768 768 48 963 r1021Part0 r1021Part1
private theorem r1021S1536N1172 : Budget r1021Packed 1021 r1021Den 1536 1172 1380 := @join r1021Packed 1021 r1021Den 1536 768 404 1355 25 r1021Part2 r1021Part3
private theorem r1021S0N2708 : Budget r1021Packed 1021 r1021Den 0 2708 2391 := @join r1021Packed 1021 r1021Den 0 1536 1172 1011 1380 r1021S0N1536 r1021S1536N1172
theorem r1021 : (∑ j : Row, |coeff 1021 j|) ≤ 8/10^11 :=
  close_row 1021 (p:=r1021Packed) (d:=r1021Den) (b:=2391) r1021Bits r1021Scale (by decide) r1021S0N2708
#print axioms r1021
end HopfSpec.MixedReport.FrozenRows.RowBatch
