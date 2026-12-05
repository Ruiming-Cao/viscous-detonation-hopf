import Round2uBatch2569P0
import Round2uBatch2569P1
import Round2uBatch2569P2
import Round2uBatch2569P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2569S0N1536 : Budget r2569Packed 2569 r2569Den 0 1536 96 := @join r2569Packed 2569 r2569Den 0 768 768 48 48 r2569Part0 r2569Part1
private theorem r2569S1536N1172 : Budget r2569Packed 2569 r2569Den 1536 1172 2728 := @join r2569Packed 2569 r2569Den 1536 768 404 48 2680 r2569Part2 r2569Part3
private theorem r2569S0N2708 : Budget r2569Packed 2569 r2569Den 0 2708 2824 := @join r2569Packed 2569 r2569Den 0 1536 1172 96 2728 r2569S0N1536 r2569S1536N1172
theorem r2569 : (∑ j : Row, |coeff 2569 j|) ≤ 8/10^11 :=
  close_row 2569 (p:=r2569Packed) (d:=r2569Den) (b:=2824) r2569Bits r2569Scale (by decide) r2569S0N2708
#print axioms r2569
end HopfSpec.MixedReport.FrozenRows.RowBatch
