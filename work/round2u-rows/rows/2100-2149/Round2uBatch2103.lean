import Round2uBatch2103P0
import Round2uBatch2103P1
import Round2uBatch2103P2
import Round2uBatch2103P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2103S0N1536 : Budget r2103Packed 2103 r2103Den 0 1536 96 := @join r2103Packed 2103 r2103Den 0 768 768 48 48 r2103Part0 r2103Part1
private theorem r2103S1536N1172 : Budget r2103Packed 2103 r2103Den 1536 1172 217 := @join r2103Packed 2103 r2103Den 1536 768 404 192 25 r2103Part2 r2103Part3
private theorem r2103S0N2708 : Budget r2103Packed 2103 r2103Den 0 2708 313 := @join r2103Packed 2103 r2103Den 0 1536 1172 96 217 r2103S0N1536 r2103S1536N1172
theorem r2103 : (∑ j : Row, |coeff 2103 j|) ≤ 8/10^11 :=
  close_row 2103 (p:=r2103Packed) (d:=r2103Den) (b:=313) r2103Bits r2103Scale (by decide) r2103S0N2708
#print axioms r2103
end HopfSpec.MixedReport.FrozenRows.RowBatch
