import Round2uBatch0980P0
import Round2uBatch0980P1
import Round2uBatch0980P2
import Round2uBatch0980P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0980S0N1536 : Budget r0980Packed 980 r0980Den 0 1536 487 := @join r0980Packed 980 r0980Den 0 768 768 48 439 r0980Part0 r0980Part1
private theorem r0980S1536N1172 : Budget r0980Packed 980 r0980Den 1536 1172 580 := @join r0980Packed 980 r0980Den 1536 768 404 555 25 r0980Part2 r0980Part3
private theorem r0980S0N2708 : Budget r0980Packed 980 r0980Den 0 2708 1067 := @join r0980Packed 980 r0980Den 0 1536 1172 487 580 r0980S0N1536 r0980S1536N1172
theorem r0980 : (∑ j : Row, |coeff 980 j|) ≤ 8/10^11 :=
  close_row 980 (p:=r0980Packed) (d:=r0980Den) (b:=1067) r0980Bits r0980Scale (by decide) r0980S0N2708
#print axioms r0980
end HopfSpec.MixedReport.FrozenRows.RowBatch
