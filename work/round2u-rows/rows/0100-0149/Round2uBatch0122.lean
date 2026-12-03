import Round2uBatch0122P0
import Round2uBatch0122P1
import Round2uBatch0122P2
import Round2uBatch0122P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0122S0N1536 : Budget r0122Packed 122 r0122Den 0 1536 4175 := @join r0122Packed 122 r0122Den 0 768 768 1959 2216 r0122Part0 r0122Part1
private theorem r0122S1536N1172 : Budget r0122Packed 122 r0122Den 1536 1172 2433 := @join r0122Packed 122 r0122Den 1536 768 404 2407 26 r0122Part2 r0122Part3
private theorem r0122S0N2708 : Budget r0122Packed 122 r0122Den 0 2708 6608 := @join r0122Packed 122 r0122Den 0 1536 1172 4175 2433 r0122S0N1536 r0122S1536N1172
theorem r0122 : (∑ j : Row, |coeff 122 j|) ≤ 8/10^11 :=
  close_row 122 (p:=r0122Packed) (d:=r0122Den) (b:=6608) r0122Bits r0122Scale (by decide) r0122S0N2708
#print axioms r0122
end HopfSpec.MixedReport.FrozenRows.RowBatch
