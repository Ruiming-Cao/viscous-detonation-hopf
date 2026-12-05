import Round2uBatch1987P0
import Round2uBatch1987P1
import Round2uBatch1987P2
import Round2uBatch1987P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1987S0N1536 : Budget r1987Packed 1987 r1987Den 0 1536 96 := @join r1987Packed 1987 r1987Den 0 768 768 48 48 r1987Part0 r1987Part1
private theorem r1987S1536N1172 : Budget r1987Packed 1987 r1987Den 1536 1172 349 := @join r1987Packed 1987 r1987Den 1536 768 404 324 25 r1987Part2 r1987Part3
private theorem r1987S0N2708 : Budget r1987Packed 1987 r1987Den 0 2708 445 := @join r1987Packed 1987 r1987Den 0 1536 1172 96 349 r1987S0N1536 r1987S1536N1172
theorem r1987 : (∑ j : Row, |coeff 1987 j|) ≤ 8/10^11 :=
  close_row 1987 (p:=r1987Packed) (d:=r1987Den) (b:=445) r1987Bits r1987Scale (by decide) r1987S0N2708
#print axioms r1987
end HopfSpec.MixedReport.FrozenRows.RowBatch
