import Round2uBatch2570P0
import Round2uBatch2570P1
import Round2uBatch2570P2
import Round2uBatch2570P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2570S0N1536 : Budget r2570Packed 2570 r2570Den 0 1536 96 := @join r2570Packed 2570 r2570Den 0 768 768 48 48 r2570Part0 r2570Part1
private theorem r2570S1536N1172 : Budget r2570Packed 2570 r2570Den 1536 1172 5325 := @join r2570Packed 2570 r2570Den 1536 768 404 48 5277 r2570Part2 r2570Part3
private theorem r2570S0N2708 : Budget r2570Packed 2570 r2570Den 0 2708 5421 := @join r2570Packed 2570 r2570Den 0 1536 1172 96 5325 r2570S0N1536 r2570S1536N1172
theorem r2570 : (∑ j : Row, |coeff 2570 j|) ≤ 8/10^11 :=
  close_row 2570 (p:=r2570Packed) (d:=r2570Den) (b:=5421) r2570Bits r2570Scale (by decide) r2570S0N2708
#print axioms r2570
end HopfSpec.MixedReport.FrozenRows.RowBatch
