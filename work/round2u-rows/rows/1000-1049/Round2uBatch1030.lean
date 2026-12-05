import Round2uBatch1030P0
import Round2uBatch1030P1
import Round2uBatch1030P2
import Round2uBatch1030P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1030S0N1536 : Budget r1030Packed 1030 r1030Den 0 1536 1652 := @join r1030Packed 1030 r1030Den 0 768 768 48 1604 r1030Part0 r1030Part1
private theorem r1030S1536N1172 : Budget r1030Packed 1030 r1030Den 1536 1172 2378 := @join r1030Packed 1030 r1030Den 1536 768 404 2352 26 r1030Part2 r1030Part3
private theorem r1030S0N2708 : Budget r1030Packed 1030 r1030Den 0 2708 4030 := @join r1030Packed 1030 r1030Den 0 1536 1172 1652 2378 r1030S0N1536 r1030S1536N1172
theorem r1030 : (∑ j : Row, |coeff 1030 j|) ≤ 8/10^11 :=
  close_row 1030 (p:=r1030Packed) (d:=r1030Den) (b:=4030) r1030Bits r1030Scale (by decide) r1030S0N2708
#print axioms r1030
end HopfSpec.MixedReport.FrozenRows.RowBatch
