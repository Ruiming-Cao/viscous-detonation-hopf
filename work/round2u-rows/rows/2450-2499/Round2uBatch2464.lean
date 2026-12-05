import Round2uBatch2464P0
import Round2uBatch2464P1
import Round2uBatch2464P2
import Round2uBatch2464P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2464S0N1536 : Budget r2464Packed 2464 r2464Den 0 1536 96 := @join r2464Packed 2464 r2464Den 0 768 768 48 48 r2464Part0 r2464Part1
private theorem r2464S1536N1172 : Budget r2464Packed 2464 r2464Den 1536 1172 1174 := @join r2464Packed 2464 r2464Den 1536 768 404 48 1126 r2464Part2 r2464Part3
private theorem r2464S0N2708 : Budget r2464Packed 2464 r2464Den 0 2708 1270 := @join r2464Packed 2464 r2464Den 0 1536 1172 96 1174 r2464S0N1536 r2464S1536N1172
theorem r2464 : (∑ j : Row, |coeff 2464 j|) ≤ 8/10^11 :=
  close_row 2464 (p:=r2464Packed) (d:=r2464Den) (b:=1270) r2464Bits r2464Scale (by decide) r2464S0N2708
#print axioms r2464
end HopfSpec.MixedReport.FrozenRows.RowBatch
