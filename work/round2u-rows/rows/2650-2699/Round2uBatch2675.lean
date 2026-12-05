import Round2uBatch2675P0
import Round2uBatch2675P1
import Round2uBatch2675P2
import Round2uBatch2675P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2675S0N1536 : Budget r2675Packed 2675 r2675Den 0 1536 96 := @join r2675Packed 2675 r2675Den 0 768 768 48 48 r2675Part0 r2675Part1
private theorem r2675S1536N1172 : Budget r2675Packed 2675 r2675Den 1536 1172 1057 := @join r2675Packed 2675 r2675Den 1536 768 404 48 1009 r2675Part2 r2675Part3
private theorem r2675S0N2708 : Budget r2675Packed 2675 r2675Den 0 2708 1153 := @join r2675Packed 2675 r2675Den 0 1536 1172 96 1057 r2675S0N1536 r2675S1536N1172
theorem r2675 : (∑ j : Row, |coeff 2675 j|) ≤ 8/10^11 :=
  close_row 2675 (p:=r2675Packed) (d:=r2675Den) (b:=1153) r2675Bits r2675Scale (by decide) r2675S0N2708
#print axioms r2675
end HopfSpec.MixedReport.FrozenRows.RowBatch
