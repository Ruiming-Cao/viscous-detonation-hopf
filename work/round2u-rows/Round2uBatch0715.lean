import Round2uBatch0715P0
import Round2uBatch0715P1
import Round2uBatch0715P2
import Round2uBatch0715P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0715S0N1536 : Budget r0715Packed 715 r0715Den 0 1536 929 := @join r0715Packed 715 r0715Den 0 768 768 136 793 r0715Part0 r0715Part1
private theorem r0715S1536N1172 : Budget r0715Packed 715 r0715Den 1536 1172 815 := @join r0715Packed 715 r0715Den 1536 768 404 790 25 r0715Part2 r0715Part3
private theorem r0715S0N2708 : Budget r0715Packed 715 r0715Den 0 2708 1744 := @join r0715Packed 715 r0715Den 0 1536 1172 929 815 r0715S0N1536 r0715S1536N1172
theorem r0715 : (∑ j : Row, |coeff 715 j|) ≤ 8/10^11 :=
  close_row 715 (p:=r0715Packed) (d:=r0715Den) (b:=1744) r0715Bits r0715Scale (by decide) r0715S0N2708
#print axioms r0715
end HopfSpec.MixedReport.FrozenRows.RowBatch
