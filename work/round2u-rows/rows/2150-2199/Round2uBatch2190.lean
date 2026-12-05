import Round2uBatch2190P0
import Round2uBatch2190P1
import Round2uBatch2190P2
import Round2uBatch2190P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2190S0N1536 : Budget r2190Packed 2190 r2190Den 0 1536 96 := @join r2190Packed 2190 r2190Den 0 768 768 48 48 r2190Part0 r2190Part1
private theorem r2190S1536N1172 : Budget r2190Packed 2190 r2190Den 1536 1172 242 := @join r2190Packed 2190 r2190Den 1536 768 404 212 30 r2190Part2 r2190Part3
private theorem r2190S0N2708 : Budget r2190Packed 2190 r2190Den 0 2708 338 := @join r2190Packed 2190 r2190Den 0 1536 1172 96 242 r2190S0N1536 r2190S1536N1172
theorem r2190 : (∑ j : Row, |coeff 2190 j|) ≤ 8/10^11 :=
  close_row 2190 (p:=r2190Packed) (d:=r2190Den) (b:=338) r2190Bits r2190Scale (by decide) r2190S0N2708
#print axioms r2190
end HopfSpec.MixedReport.FrozenRows.RowBatch
