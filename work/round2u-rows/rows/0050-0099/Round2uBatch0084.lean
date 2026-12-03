import Round2uBatch0084P0
import Round2uBatch0084P1
import Round2uBatch0084P2
import Round2uBatch0084P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0084S0N1536 : Budget r0084Packed 84 r0084Den 0 1536 1089 := @join r0084Packed 84 r0084Den 0 768 768 489 600 r0084Part0 r0084Part1
private theorem r0084S1536N1172 : Budget r0084Packed 84 r0084Den 1536 1172 619 := @join r0084Packed 84 r0084Den 1536 768 404 594 25 r0084Part2 r0084Part3
private theorem r0084S0N2708 : Budget r0084Packed 84 r0084Den 0 2708 1708 := @join r0084Packed 84 r0084Den 0 1536 1172 1089 619 r0084S0N1536 r0084S1536N1172
theorem r0084 : (∑ j : Row, |coeff 84 j|) ≤ 8/10^11 :=
  close_row 84 (p:=r0084Packed) (d:=r0084Den) (b:=1708) r0084Bits r0084Scale (by decide) r0084S0N2708
#print axioms r0084
end HopfSpec.MixedReport.FrozenRows.RowBatch
