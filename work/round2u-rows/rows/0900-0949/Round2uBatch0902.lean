import Round2uBatch0902P0
import Round2uBatch0902P1
import Round2uBatch0902P2
import Round2uBatch0902P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0902S0N1536 : Budget r0902Packed 902 r0902Den 0 1536 1986 := @join r0902Packed 902 r0902Den 0 768 768 48 1938 r0902Part0 r0902Part1
private theorem r0902S1536N1172 : Budget r0902Packed 902 r0902Den 1536 1172 2418 := @join r0902Packed 902 r0902Den 1536 768 404 2392 26 r0902Part2 r0902Part3
private theorem r0902S0N2708 : Budget r0902Packed 902 r0902Den 0 2708 4404 := @join r0902Packed 902 r0902Den 0 1536 1172 1986 2418 r0902S0N1536 r0902S1536N1172
theorem r0902 : (∑ j : Row, |coeff 902 j|) ≤ 8/10^11 :=
  close_row 902 (p:=r0902Packed) (d:=r0902Den) (b:=4404) r0902Bits r0902Scale (by decide) r0902S0N2708
#print axioms r0902
end HopfSpec.MixedReport.FrozenRows.RowBatch
