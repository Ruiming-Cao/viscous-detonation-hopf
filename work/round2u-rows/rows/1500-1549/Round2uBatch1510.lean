import Round2uBatch1510P0
import Round2uBatch1510P1
import Round2uBatch1510P2
import Round2uBatch1510P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1510S0N1536 : Budget r1510Packed 1510 r1510Den 0 1536 191 := @join r1510Packed 1510 r1510Den 0 768 768 48 143 r1510Part0 r1510Part1
private theorem r1510S1536N1172 : Budget r1510Packed 1510 r1510Den 1536 1172 2234 := @join r1510Packed 1510 r1510Den 1536 768 404 2207 27 r1510Part2 r1510Part3
private theorem r1510S0N2708 : Budget r1510Packed 1510 r1510Den 0 2708 2425 := @join r1510Packed 1510 r1510Den 0 1536 1172 191 2234 r1510S0N1536 r1510S1536N1172
theorem r1510 : (∑ j : Row, |coeff 1510 j|) ≤ 8/10^11 :=
  close_row 1510 (p:=r1510Packed) (d:=r1510Den) (b:=2425) r1510Bits r1510Scale (by decide) r1510S0N2708
#print axioms r1510
end HopfSpec.MixedReport.FrozenRows.RowBatch
