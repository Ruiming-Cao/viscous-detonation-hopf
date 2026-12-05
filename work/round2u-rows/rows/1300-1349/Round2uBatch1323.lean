import Round2uBatch1323P0
import Round2uBatch1323P1
import Round2uBatch1323P2
import Round2uBatch1323P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1323S0N1536 : Budget r1323Packed 1323 r1323Den 0 1536 346 := @join r1323Packed 1323 r1323Den 0 768 768 48 298 r1323Part0 r1323Part1
private theorem r1323S1536N1172 : Budget r1323Packed 1323 r1323Den 1536 1172 801 := @join r1323Packed 1323 r1323Den 1536 768 404 776 25 r1323Part2 r1323Part3
private theorem r1323S0N2708 : Budget r1323Packed 1323 r1323Den 0 2708 1147 := @join r1323Packed 1323 r1323Den 0 1536 1172 346 801 r1323S0N1536 r1323S1536N1172
theorem r1323 : (∑ j : Row, |coeff 1323 j|) ≤ 8/10^11 :=
  close_row 1323 (p:=r1323Packed) (d:=r1323Den) (b:=1147) r1323Bits r1323Scale (by decide) r1323S0N2708
#print axioms r1323
end HopfSpec.MixedReport.FrozenRows.RowBatch
