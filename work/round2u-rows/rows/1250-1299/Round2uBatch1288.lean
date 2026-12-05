import Round2uBatch1288P0
import Round2uBatch1288P1
import Round2uBatch1288P2
import Round2uBatch1288P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1288S0N1536 : Budget r1288Packed 1288 r1288Den 0 1536 322 := @join r1288Packed 1288 r1288Den 0 768 768 48 274 r1288Part0 r1288Part1
private theorem r1288S1536N1172 : Budget r1288Packed 1288 r1288Den 1536 1172 648 := @join r1288Packed 1288 r1288Den 1536 768 404 623 25 r1288Part2 r1288Part3
private theorem r1288S0N2708 : Budget r1288Packed 1288 r1288Den 0 2708 970 := @join r1288Packed 1288 r1288Den 0 1536 1172 322 648 r1288S0N1536 r1288S1536N1172
theorem r1288 : (∑ j : Row, |coeff 1288 j|) ≤ 8/10^11 :=
  close_row 1288 (p:=r1288Packed) (d:=r1288Den) (b:=970) r1288Bits r1288Scale (by decide) r1288S0N2708
#print axioms r1288
end HopfSpec.MixedReport.FrozenRows.RowBatch
