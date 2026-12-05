import Round2uBatch2501P0
import Round2uBatch2501P1
import Round2uBatch2501P2
import Round2uBatch2501P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2501S0N1536 : Budget r2501Packed 2501 r2501Den 0 1536 96 := @join r2501Packed 2501 r2501Den 0 768 768 48 48 r2501Part0 r2501Part1
private theorem r2501S1536N1172 : Budget r2501Packed 2501 r2501Den 1536 1172 3798 := @join r2501Packed 2501 r2501Den 1536 768 404 48 3750 r2501Part2 r2501Part3
private theorem r2501S0N2708 : Budget r2501Packed 2501 r2501Den 0 2708 3894 := @join r2501Packed 2501 r2501Den 0 1536 1172 96 3798 r2501S0N1536 r2501S1536N1172
theorem r2501 : (∑ j : Row, |coeff 2501 j|) ≤ 8/10^11 :=
  close_row 2501 (p:=r2501Packed) (d:=r2501Den) (b:=3894) r2501Bits r2501Scale (by decide) r2501S0N2708
#print axioms r2501
end HopfSpec.MixedReport.FrozenRows.RowBatch
