import Round2uBatch0940P0
import Round2uBatch0940P1
import Round2uBatch0940P2
import Round2uBatch0940P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0940S0N1536 : Budget r0940Packed 940 r0940Den 0 1536 537 := @join r0940Packed 940 r0940Den 0 768 768 48 489 r0940Part0 r0940Part1
private theorem r0940S1536N1172 : Budget r0940Packed 940 r0940Den 1536 1172 568 := @join r0940Packed 940 r0940Den 1536 768 404 543 25 r0940Part2 r0940Part3
private theorem r0940S0N2708 : Budget r0940Packed 940 r0940Den 0 2708 1105 := @join r0940Packed 940 r0940Den 0 1536 1172 537 568 r0940S0N1536 r0940S1536N1172
theorem r0940 : (∑ j : Row, |coeff 940 j|) ≤ 8/10^11 :=
  close_row 940 (p:=r0940Packed) (d:=r0940Den) (b:=1105) r0940Bits r0940Scale (by decide) r0940S0N2708
#print axioms r0940
end HopfSpec.MixedReport.FrozenRows.RowBatch
