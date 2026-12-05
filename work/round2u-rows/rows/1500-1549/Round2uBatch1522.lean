import Round2uBatch1522P0
import Round2uBatch1522P1
import Round2uBatch1522P2
import Round2uBatch1522P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1522S0N1536 : Budget r1522Packed 1522 r1522Den 0 1536 184 := @join r1522Packed 1522 r1522Den 0 768 768 48 136 r1522Part0 r1522Part1
private theorem r1522S1536N1172 : Budget r1522Packed 1522 r1522Den 1536 1172 2436 := @join r1522Packed 1522 r1522Den 1536 768 404 2411 25 r1522Part2 r1522Part3
private theorem r1522S0N2708 : Budget r1522Packed 1522 r1522Den 0 2708 2620 := @join r1522Packed 1522 r1522Den 0 1536 1172 184 2436 r1522S0N1536 r1522S1536N1172
theorem r1522 : (∑ j : Row, |coeff 1522 j|) ≤ 8/10^11 :=
  close_row 1522 (p:=r1522Packed) (d:=r1522Den) (b:=2620) r1522Bits r1522Scale (by decide) r1522S0N2708
#print axioms r1522
end HopfSpec.MixedReport.FrozenRows.RowBatch
