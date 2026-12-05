import Round2uBatch1344P0
import Round2uBatch1344P1
import Round2uBatch1344P2
import Round2uBatch1344P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1344S0N1536 : Budget r1344Packed 1344 r1344Den 0 1536 244 := @join r1344Packed 1344 r1344Den 0 768 768 48 196 r1344Part0 r1344Part1
private theorem r1344S1536N1172 : Budget r1344Packed 1344 r1344Den 1536 1172 634 := @join r1344Packed 1344 r1344Den 1536 768 404 609 25 r1344Part2 r1344Part3
private theorem r1344S0N2708 : Budget r1344Packed 1344 r1344Den 0 2708 878 := @join r1344Packed 1344 r1344Den 0 1536 1172 244 634 r1344S0N1536 r1344S1536N1172
theorem r1344 : (∑ j : Row, |coeff 1344 j|) ≤ 8/10^11 :=
  close_row 1344 (p:=r1344Packed) (d:=r1344Den) (b:=878) r1344Bits r1344Scale (by decide) r1344S0N2708
#print axioms r1344
end HopfSpec.MixedReport.FrozenRows.RowBatch
