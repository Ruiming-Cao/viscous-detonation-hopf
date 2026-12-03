import Round2uBatch0682P0
import Round2uBatch0682P1
import Round2uBatch0682P2
import Round2uBatch0682P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0682S0N1536 : Budget r0682Packed 682 r0682Den 0 1536 2778 := @join r0682Packed 682 r0682Den 0 768 768 326 2452 r0682Part0 r0682Part1
private theorem r0682S1536N1172 : Budget r0682Packed 682 r0682Den 1536 1172 2377 := @join r0682Packed 682 r0682Den 1536 768 404 2352 25 r0682Part2 r0682Part3
private theorem r0682S0N2708 : Budget r0682Packed 682 r0682Den 0 2708 5155 := @join r0682Packed 682 r0682Den 0 1536 1172 2778 2377 r0682S0N1536 r0682S1536N1172
theorem r0682 : (∑ j : Row, |coeff 682 j|) ≤ 8/10^11 :=
  close_row 682 (p:=r0682Packed) (d:=r0682Den) (b:=5155) r0682Bits r0682Scale (by decide) r0682S0N2708
#print axioms r0682
end HopfSpec.MixedReport.FrozenRows.RowBatch
