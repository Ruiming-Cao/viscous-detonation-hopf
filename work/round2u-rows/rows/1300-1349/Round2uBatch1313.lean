import Round2uBatch1313P0
import Round2uBatch1313P1
import Round2uBatch1313P2
import Round2uBatch1313P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1313S0N1536 : Budget r1313Packed 1313 r1313Den 0 1536 505 := @join r1313Packed 1313 r1313Den 0 768 768 48 457 r1313Part0 r1313Part1
private theorem r1313S1536N1172 : Budget r1313Packed 1313 r1313Den 1536 1172 1390 := @join r1313Packed 1313 r1313Den 1536 768 404 1365 25 r1313Part2 r1313Part3
private theorem r1313S0N2708 : Budget r1313Packed 1313 r1313Den 0 2708 1895 := @join r1313Packed 1313 r1313Den 0 1536 1172 505 1390 r1313S0N1536 r1313S1536N1172
theorem r1313 : (∑ j : Row, |coeff 1313 j|) ≤ 8/10^11 :=
  close_row 1313 (p:=r1313Packed) (d:=r1313Den) (b:=1895) r1313Bits r1313Scale (by decide) r1313S0N2708
#print axioms r1313
end HopfSpec.MixedReport.FrozenRows.RowBatch
