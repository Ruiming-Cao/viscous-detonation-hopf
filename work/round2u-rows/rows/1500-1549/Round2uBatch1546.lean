import Round2uBatch1546P0
import Round2uBatch1546P1
import Round2uBatch1546P2
import Round2uBatch1546P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1546S0N1536 : Budget r1546Packed 1546 r1546Den 0 1536 102 := @join r1546Packed 1546 r1546Den 0 768 768 48 54 r1546Part0 r1546Part1
private theorem r1546S1536N1172 : Budget r1546Packed 1546 r1546Den 1536 1172 2355 := @join r1546Packed 1546 r1546Den 1536 768 404 2328 27 r1546Part2 r1546Part3
private theorem r1546S0N2708 : Budget r1546Packed 1546 r1546Den 0 2708 2457 := @join r1546Packed 1546 r1546Den 0 1536 1172 102 2355 r1546S0N1536 r1546S1536N1172
theorem r1546 : (∑ j : Row, |coeff 1546 j|) ≤ 8/10^11 :=
  close_row 1546 (p:=r1546Packed) (d:=r1546Den) (b:=2457) r1546Bits r1546Scale (by decide) r1546S0N2708
#print axioms r1546
end HopfSpec.MixedReport.FrozenRows.RowBatch
