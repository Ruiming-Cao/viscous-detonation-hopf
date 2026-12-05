import Round2uBatch2534P0
import Round2uBatch2534P1
import Round2uBatch2534P2
import Round2uBatch2534P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2534S0N1536 : Budget r2534Packed 2534 r2534Den 0 1536 96 := @join r2534Packed 2534 r2534Den 0 768 768 48 48 r2534Part0 r2534Part1
private theorem r2534S1536N1172 : Budget r2534Packed 2534 r2534Den 1536 1172 5391 := @join r2534Packed 2534 r2534Den 1536 768 404 48 5343 r2534Part2 r2534Part3
private theorem r2534S0N2708 : Budget r2534Packed 2534 r2534Den 0 2708 5487 := @join r2534Packed 2534 r2534Den 0 1536 1172 96 5391 r2534S0N1536 r2534S1536N1172
theorem r2534 : (∑ j : Row, |coeff 2534 j|) ≤ 8/10^11 :=
  close_row 2534 (p:=r2534Packed) (d:=r2534Den) (b:=5487) r2534Bits r2534Scale (by decide) r2534S0N2708
#print axioms r2534
end HopfSpec.MixedReport.FrozenRows.RowBatch
