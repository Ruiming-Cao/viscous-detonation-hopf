import Round2uBatch2605P0
import Round2uBatch2605P1
import Round2uBatch2605P2
import Round2uBatch2605P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2605S0N1536 : Budget r2605Packed 2605 r2605Den 0 1536 96 := @join r2605Packed 2605 r2605Den 0 768 768 48 48 r2605Part0 r2605Part1
private theorem r2605S1536N1172 : Budget r2605Packed 2605 r2605Den 1536 1172 2031 := @join r2605Packed 2605 r2605Den 1536 768 404 48 1983 r2605Part2 r2605Part3
private theorem r2605S0N2708 : Budget r2605Packed 2605 r2605Den 0 2708 2127 := @join r2605Packed 2605 r2605Den 0 1536 1172 96 2031 r2605S0N1536 r2605S1536N1172
theorem r2605 : (∑ j : Row, |coeff 2605 j|) ≤ 8/10^11 :=
  close_row 2605 (p:=r2605Packed) (d:=r2605Den) (b:=2127) r2605Bits r2605Scale (by decide) r2605S0N2708
#print axioms r2605
end HopfSpec.MixedReport.FrozenRows.RowBatch
