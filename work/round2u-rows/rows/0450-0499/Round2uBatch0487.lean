import Round2uBatch0487P0
import Round2uBatch0487P1
import Round2uBatch0487P2
import Round2uBatch0487P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0487S0N1536 : Budget r0487Packed 487 r0487Den 0 1536 1131 := @join r0487Packed 487 r0487Den 0 768 768 345 786 r0487Part0 r0487Part1
private theorem r0487S1536N1172 : Budget r0487Packed 487 r0487Den 1536 1172 829 := @join r0487Packed 487 r0487Den 1536 768 404 804 25 r0487Part2 r0487Part3
private theorem r0487S0N2708 : Budget r0487Packed 487 r0487Den 0 2708 1960 := @join r0487Packed 487 r0487Den 0 1536 1172 1131 829 r0487S0N1536 r0487S1536N1172
theorem r0487 : (∑ j : Row, |coeff 487 j|) ≤ 8/10^11 :=
  close_row 487 (p:=r0487Packed) (d:=r0487Den) (b:=1960) r0487Bits r0487Scale (by decide) r0487S0N2708
#print axioms r0487
end HopfSpec.MixedReport.FrozenRows.RowBatch
