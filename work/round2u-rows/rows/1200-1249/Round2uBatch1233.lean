import Round2uBatch1233P0
import Round2uBatch1233P1
import Round2uBatch1233P2
import Round2uBatch1233P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1233S0N1536 : Budget r1233Packed 1233 r1233Den 0 1536 650 := @join r1233Packed 1233 r1233Den 0 768 768 48 602 r1233Part0 r1233Part1
private theorem r1233S1536N1172 : Budget r1233Packed 1233 r1233Den 1536 1172 1445 := @join r1233Packed 1233 r1233Den 1536 768 404 1420 25 r1233Part2 r1233Part3
private theorem r1233S0N2708 : Budget r1233Packed 1233 r1233Den 0 2708 2095 := @join r1233Packed 1233 r1233Den 0 1536 1172 650 1445 r1233S0N1536 r1233S1536N1172
theorem r1233 : (∑ j : Row, |coeff 1233 j|) ≤ 8/10^11 :=
  close_row 1233 (p:=r1233Packed) (d:=r1233Den) (b:=2095) r1233Bits r1233Scale (by decide) r1233S0N2708
#print axioms r1233
end HopfSpec.MixedReport.FrozenRows.RowBatch
