import Round2uBatch1673P0
import Round2uBatch1673P1
import Round2uBatch1673P2
import Round2uBatch1673P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1673S0N1536 : Budget r1673Packed 1673 r1673Den 0 1536 96 := @join r1673Packed 1673 r1673Den 0 768 768 48 48 r1673Part0 r1673Part1
private theorem r1673S1536N1172 : Budget r1673Packed 1673 r1673Den 1536 1172 1055 := @join r1673Packed 1673 r1673Den 1536 768 404 1030 25 r1673Part2 r1673Part3
private theorem r1673S0N2708 : Budget r1673Packed 1673 r1673Den 0 2708 1151 := @join r1673Packed 1673 r1673Den 0 1536 1172 96 1055 r1673S0N1536 r1673S1536N1172
theorem r1673 : (∑ j : Row, |coeff 1673 j|) ≤ 8/10^11 :=
  close_row 1673 (p:=r1673Packed) (d:=r1673Den) (b:=1151) r1673Bits r1673Scale (by decide) r1673S0N2708
#print axioms r1673
end HopfSpec.MixedReport.FrozenRows.RowBatch
