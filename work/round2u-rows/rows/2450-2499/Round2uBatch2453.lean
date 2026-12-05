import Round2uBatch2453P0
import Round2uBatch2453P1
import Round2uBatch2453P2
import Round2uBatch2453P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2453S0N1536 : Budget r2453Packed 2453 r2453Den 0 1536 96 := @join r2453Packed 2453 r2453Den 0 768 768 48 48 r2453Part0 r2453Part1
private theorem r2453S1536N1172 : Budget r2453Packed 2453 r2453Den 1536 1172 2787 := @join r2453Packed 2453 r2453Den 1536 768 404 48 2739 r2453Part2 r2453Part3
private theorem r2453S0N2708 : Budget r2453Packed 2453 r2453Den 0 2708 2883 := @join r2453Packed 2453 r2453Den 0 1536 1172 96 2787 r2453S0N1536 r2453S1536N1172
theorem r2453 : (∑ j : Row, |coeff 2453 j|) ≤ 8/10^11 :=
  close_row 2453 (p:=r2453Packed) (d:=r2453Den) (b:=2883) r2453Bits r2453Scale (by decide) r2453S0N2708
#print axioms r2453
end HopfSpec.MixedReport.FrozenRows.RowBatch
