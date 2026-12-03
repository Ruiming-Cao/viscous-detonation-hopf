import Round2uBatch0718P0
import Round2uBatch0718P1
import Round2uBatch0718P2
import Round2uBatch0718P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0718S0N1536 : Budget r0718Packed 718 r0718Den 0 1536 2631 := @join r0718Packed 718 r0718Den 0 768 768 232 2399 r0718Part0 r0718Part1
private theorem r0718S1536N1172 : Budget r0718Packed 718 r0718Den 1536 1172 2291 := @join r0718Packed 718 r0718Den 1536 768 404 2264 27 r0718Part2 r0718Part3
private theorem r0718S0N2708 : Budget r0718Packed 718 r0718Den 0 2708 4922 := @join r0718Packed 718 r0718Den 0 1536 1172 2631 2291 r0718S0N1536 r0718S1536N1172
theorem r0718 : (∑ j : Row, |coeff 718 j|) ≤ 8/10^11 :=
  close_row 718 (p:=r0718Packed) (d:=r0718Den) (b:=4922) r0718Bits r0718Scale (by decide) r0718S0N2708
#print axioms r0718
end HopfSpec.MixedReport.FrozenRows.RowBatch
