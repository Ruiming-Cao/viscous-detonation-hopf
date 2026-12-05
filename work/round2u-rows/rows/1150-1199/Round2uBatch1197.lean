import Round2uBatch1197P0
import Round2uBatch1197P1
import Round2uBatch1197P2
import Round2uBatch1197P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1197S0N1536 : Budget r1197Packed 1197 r1197Den 0 1536 758 := @join r1197Packed 1197 r1197Den 0 768 768 48 710 r1197Part0 r1197Part1
private theorem r1197S1536N1172 : Budget r1197Packed 1197 r1197Den 1536 1172 1457 := @join r1197Packed 1197 r1197Den 1536 768 404 1432 25 r1197Part2 r1197Part3
private theorem r1197S0N2708 : Budget r1197Packed 1197 r1197Den 0 2708 2215 := @join r1197Packed 1197 r1197Den 0 1536 1172 758 1457 r1197S0N1536 r1197S1536N1172
theorem r1197 : (∑ j : Row, |coeff 1197 j|) ≤ 8/10^11 :=
  close_row 1197 (p:=r1197Packed) (d:=r1197Den) (b:=2215) r1197Bits r1197Scale (by decide) r1197S0N2708
#print axioms r1197
end HopfSpec.MixedReport.FrozenRows.RowBatch
