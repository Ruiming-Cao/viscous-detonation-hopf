import Round2uBatch0933P0
import Round2uBatch0933P1
import Round2uBatch0933P2
import Round2uBatch0933P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0933S0N1536 : Budget r0933Packed 933 r0933Den 0 1536 1223 := @join r0933Packed 933 r0933Den 0 768 768 48 1175 r0933Part0 r0933Part1
private theorem r0933S1536N1172 : Budget r0933Packed 933 r0933Den 1536 1172 1347 := @join r0933Packed 933 r0933Den 1536 768 404 1322 25 r0933Part2 r0933Part3
private theorem r0933S0N2708 : Budget r0933Packed 933 r0933Den 0 2708 2570 := @join r0933Packed 933 r0933Den 0 1536 1172 1223 1347 r0933S0N1536 r0933S1536N1172
theorem r0933 : (∑ j : Row, |coeff 933 j|) ≤ 8/10^11 :=
  close_row 933 (p:=r0933Packed) (d:=r0933Den) (b:=2570) r0933Bits r0933Scale (by decide) r0933S0N2708
#print axioms r0933
end HopfSpec.MixedReport.FrozenRows.RowBatch
