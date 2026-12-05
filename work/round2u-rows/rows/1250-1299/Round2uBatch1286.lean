import Round2uBatch1286P0
import Round2uBatch1286P1
import Round2uBatch1286P2
import Round2uBatch1286P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1286S0N1536 : Budget r1286Packed 1286 r1286Den 0 1536 864 := @join r1286Packed 1286 r1286Den 0 768 768 48 816 r1286Part0 r1286Part1
private theorem r1286S1536N1172 : Budget r1286Packed 1286 r1286Den 1536 1172 2272 := @join r1286Packed 1286 r1286Den 1536 768 404 2245 27 r1286Part2 r1286Part3
private theorem r1286S0N2708 : Budget r1286Packed 1286 r1286Den 0 2708 3136 := @join r1286Packed 1286 r1286Den 0 1536 1172 864 2272 r1286S0N1536 r1286S1536N1172
theorem r1286 : (∑ j : Row, |coeff 1286 j|) ≤ 8/10^11 :=
  close_row 1286 (p:=r1286Packed) (d:=r1286Den) (b:=3136) r1286Bits r1286Scale (by decide) r1286S0N2708
#print axioms r1286
end HopfSpec.MixedReport.FrozenRows.RowBatch
