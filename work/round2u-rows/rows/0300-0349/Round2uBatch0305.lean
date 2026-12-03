import Round2uBatch0305P0
import Round2uBatch0305P1
import Round2uBatch0305P2
import Round2uBatch0305P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0305S0N1536 : Budget r0305Packed 305 r0305Den 0 1536 2175 := @join r0305Packed 305 r0305Den 0 768 768 797 1378 r0305Part0 r0305Part1
private theorem r0305S1536N1172 : Budget r0305Packed 305 r0305Den 1536 1172 1429 := @join r0305Packed 305 r0305Den 1536 768 404 1404 25 r0305Part2 r0305Part3
private theorem r0305S0N2708 : Budget r0305Packed 305 r0305Den 0 2708 3604 := @join r0305Packed 305 r0305Den 0 1536 1172 2175 1429 r0305S0N1536 r0305S1536N1172
theorem r0305 : (∑ j : Row, |coeff 305 j|) ≤ 8/10^11 :=
  close_row 305 (p:=r0305Packed) (d:=r0305Den) (b:=3604) r0305Bits r0305Scale (by decide) r0305S0N2708
#print axioms r0305
end HopfSpec.MixedReport.FrozenRows.RowBatch
