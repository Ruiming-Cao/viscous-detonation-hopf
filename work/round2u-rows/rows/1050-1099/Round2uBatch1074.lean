import Round2uBatch1074P0
import Round2uBatch1074P1
import Round2uBatch1074P2
import Round2uBatch1074P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1074S0N1536 : Budget r1074Packed 1074 r1074Den 0 1536 1394 := @join r1074Packed 1074 r1074Den 0 768 768 48 1346 r1074Part0 r1074Part1
private theorem r1074S1536N1172 : Budget r1074Packed 1074 r1074Den 1536 1172 2331 := @join r1074Packed 1074 r1074Den 1536 768 404 2305 26 r1074Part2 r1074Part3
private theorem r1074S0N2708 : Budget r1074Packed 1074 r1074Den 0 2708 3725 := @join r1074Packed 1074 r1074Den 0 1536 1172 1394 2331 r1074S0N1536 r1074S1536N1172
theorem r1074 : (∑ j : Row, |coeff 1074 j|) ≤ 8/10^11 :=
  close_row 1074 (p:=r1074Packed) (d:=r1074Den) (b:=3725) r1074Bits r1074Scale (by decide) r1074S0N2708
#print axioms r1074
end HopfSpec.MixedReport.FrozenRows.RowBatch
