import Round2uBatch1316P0
import Round2uBatch1316P1
import Round2uBatch1316P2
import Round2uBatch1316P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1316S0N1536 : Budget r1316Packed 1316 r1316Den 0 1536 275 := @join r1316Packed 1316 r1316Den 0 768 768 48 227 r1316Part0 r1316Part1
private theorem r1316S1536N1172 : Budget r1316Packed 1316 r1316Den 1536 1172 596 := @join r1316Packed 1316 r1316Den 1536 768 404 571 25 r1316Part2 r1316Part3
private theorem r1316S0N2708 : Budget r1316Packed 1316 r1316Den 0 2708 871 := @join r1316Packed 1316 r1316Den 0 1536 1172 275 596 r1316S0N1536 r1316S1536N1172
theorem r1316 : (∑ j : Row, |coeff 1316 j|) ≤ 8/10^11 :=
  close_row 1316 (p:=r1316Packed) (d:=r1316Den) (b:=871) r1316Bits r1316Scale (by decide) r1316S0N2708
#print axioms r1316
end HopfSpec.MixedReport.FrozenRows.RowBatch
