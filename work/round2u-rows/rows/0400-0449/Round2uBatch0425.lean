import Round2uBatch0425P0
import Round2uBatch0425P1
import Round2uBatch0425P2
import Round2uBatch0425P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0425S0N1536 : Budget r0425Packed 425 r0425Den 0 1536 1930 := @join r0425Packed 425 r0425Den 0 768 768 617 1313 r0425Part0 r0425Part1
private theorem r0425S1536N1172 : Budget r0425Packed 425 r0425Den 1536 1172 1393 := @join r0425Packed 425 r0425Den 1536 768 404 1368 25 r0425Part2 r0425Part3
private theorem r0425S0N2708 : Budget r0425Packed 425 r0425Den 0 2708 3323 := @join r0425Packed 425 r0425Den 0 1536 1172 1930 1393 r0425S0N1536 r0425S1536N1172
theorem r0425 : (∑ j : Row, |coeff 425 j|) ≤ 8/10^11 :=
  close_row 425 (p:=r0425Packed) (d:=r0425Den) (b:=3323) r0425Bits r0425Scale (by decide) r0425S0N2708
#print axioms r0425
end HopfSpec.MixedReport.FrozenRows.RowBatch
