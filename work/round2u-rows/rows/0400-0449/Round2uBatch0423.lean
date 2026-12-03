import Round2uBatch0423P0
import Round2uBatch0423P1
import Round2uBatch0423P2
import Round2uBatch0423P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0423S0N1536 : Budget r0423Packed 423 r0423Den 0 1536 1163 := @join r0423Packed 423 r0423Den 0 768 768 410 753 r0423Part0 r0423Part1
private theorem r0423S1536N1172 : Budget r0423Packed 423 r0423Den 1536 1172 787 := @join r0423Packed 423 r0423Den 1536 768 404 762 25 r0423Part2 r0423Part3
private theorem r0423S0N2708 : Budget r0423Packed 423 r0423Den 0 2708 1950 := @join r0423Packed 423 r0423Den 0 1536 1172 1163 787 r0423S0N1536 r0423S1536N1172
theorem r0423 : (∑ j : Row, |coeff 423 j|) ≤ 8/10^11 :=
  close_row 423 (p:=r0423Packed) (d:=r0423Den) (b:=1950) r0423Bits r0423Scale (by decide) r0423S0N2708
#print axioms r0423
end HopfSpec.MixedReport.FrozenRows.RowBatch
