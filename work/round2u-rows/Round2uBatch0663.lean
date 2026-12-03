import Round2uBatch0663P0
import Round2uBatch0663P1
import Round2uBatch0663P2
import Round2uBatch0663P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0663S0N1536 : Budget r0663Packed 663 r0663Den 0 1536 982 := @join r0663Packed 663 r0663Den 0 768 768 190 792 r0663Part0 r0663Part1
private theorem r0663S1536N1172 : Budget r0663Packed 663 r0663Den 1536 1172 778 := @join r0663Packed 663 r0663Den 1536 768 404 753 25 r0663Part2 r0663Part3
private theorem r0663S0N2708 : Budget r0663Packed 663 r0663Den 0 2708 1760 := @join r0663Packed 663 r0663Den 0 1536 1172 982 778 r0663S0N1536 r0663S1536N1172
theorem r0663 : (∑ j : Row, |coeff 663 j|) ≤ 8/10^11 :=
  close_row 663 (p:=r0663Packed) (d:=r0663Den) (b:=1760) r0663Bits r0663Scale (by decide) r0663S0N2708
#print axioms r0663
end HopfSpec.MixedReport.FrozenRows.RowBatch
