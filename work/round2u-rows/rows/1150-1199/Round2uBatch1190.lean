import Round2uBatch1190P0
import Round2uBatch1190P1
import Round2uBatch1190P2
import Round2uBatch1190P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1190S0N1536 : Budget r1190Packed 1190 r1190Den 0 1536 1218 := @join r1190Packed 1190 r1190Den 0 768 768 48 1170 r1190Part0 r1190Part1
private theorem r1190S1536N1172 : Budget r1190Packed 1190 r1190Den 1536 1172 2349 := @join r1190Packed 1190 r1190Den 1536 768 404 2324 25 r1190Part2 r1190Part3
private theorem r1190S0N2708 : Budget r1190Packed 1190 r1190Den 0 2708 3567 := @join r1190Packed 1190 r1190Den 0 1536 1172 1218 2349 r1190S0N1536 r1190S1536N1172
theorem r1190 : (∑ j : Row, |coeff 1190 j|) ≤ 8/10^11 :=
  close_row 1190 (p:=r1190Packed) (d:=r1190Den) (b:=3567) r1190Bits r1190Scale (by decide) r1190S0N2708
#print axioms r1190
end HopfSpec.MixedReport.FrozenRows.RowBatch
