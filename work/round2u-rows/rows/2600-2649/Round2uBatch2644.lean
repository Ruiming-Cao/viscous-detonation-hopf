import Round2uBatch2644P0
import Round2uBatch2644P1
import Round2uBatch2644P2
import Round2uBatch2644P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2644S0N1536 : Budget r2644Packed 2644 r2644Den 0 1536 96 := @join r2644Packed 2644 r2644Den 0 768 768 48 48 r2644Part0 r2644Part1
private theorem r2644S1536N1172 : Budget r2644Packed 2644 r2644Den 1536 1172 405 := @join r2644Packed 2644 r2644Den 1536 768 404 48 357 r2644Part2 r2644Part3
private theorem r2644S0N2708 : Budget r2644Packed 2644 r2644Den 0 2708 501 := @join r2644Packed 2644 r2644Den 0 1536 1172 96 405 r2644S0N1536 r2644S1536N1172
theorem r2644 : (∑ j : Row, |coeff 2644 j|) ≤ 8/10^11 :=
  close_row 2644 (p:=r2644Packed) (d:=r2644Den) (b:=501) r2644Bits r2644Scale (by decide) r2644S0N2708
#print axioms r2644
end HopfSpec.MixedReport.FrozenRows.RowBatch
