import Round2uBatch0401P0
import Round2uBatch0401P1
import Round2uBatch0401P2
import Round2uBatch0401P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0401S0N1536 : Budget r0401Packed 401 r0401Den 0 1536 2005 := @join r0401Packed 401 r0401Den 0 768 768 655 1350 r0401Part0 r0401Part1
private theorem r0401S1536N1172 : Budget r0401Packed 401 r0401Den 1536 1172 1388 := @join r0401Packed 401 r0401Den 1536 768 404 1363 25 r0401Part2 r0401Part3
private theorem r0401S0N2708 : Budget r0401Packed 401 r0401Den 0 2708 3393 := @join r0401Packed 401 r0401Den 0 1536 1172 2005 1388 r0401S0N1536 r0401S1536N1172
theorem r0401 : (∑ j : Row, |coeff 401 j|) ≤ 8/10^11 :=
  close_row 401 (p:=r0401Packed) (d:=r0401Den) (b:=3393) r0401Bits r0401Scale (by decide) r0401S0N2708
#print axioms r0401
end HopfSpec.MixedReport.FrozenRows.RowBatch
