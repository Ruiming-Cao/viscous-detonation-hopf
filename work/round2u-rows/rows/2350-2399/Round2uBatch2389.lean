import Round2uBatch2389P0
import Round2uBatch2389P1
import Round2uBatch2389P2
import Round2uBatch2389P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2389S0N1536 : Budget r2389Packed 2389 r2389Den 0 1536 96 := @join r2389Packed 2389 r2389Den 0 768 768 48 48 r2389Part0 r2389Part1
private theorem r2389S1536N1172 : Budget r2389Packed 2389 r2389Den 1536 1172 921 := @join r2389Packed 2389 r2389Den 1536 768 404 48 873 r2389Part2 r2389Part3
private theorem r2389S0N2708 : Budget r2389Packed 2389 r2389Den 0 2708 1017 := @join r2389Packed 2389 r2389Den 0 1536 1172 96 921 r2389S0N1536 r2389S1536N1172
theorem r2389 : (∑ j : Row, |coeff 2389 j|) ≤ 8/10^11 :=
  close_row 2389 (p:=r2389Packed) (d:=r2389Den) (b:=1017) r2389Bits r2389Scale (by decide) r2389S0N2708
#print axioms r2389
end HopfSpec.MixedReport.FrozenRows.RowBatch
