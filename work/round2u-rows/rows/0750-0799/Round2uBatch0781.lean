import Round2uBatch0781P0
import Round2uBatch0781P1
import Round2uBatch0781P2
import Round2uBatch0781P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0781S0N1536 : Budget r0781Packed 781 r0781Den 0 1536 1378 := @join r0781Packed 781 r0781Den 0 768 768 48 1330 r0781Part0 r0781Part1
private theorem r0781S1536N1172 : Budget r0781Packed 781 r0781Den 1536 1172 1465 := @join r0781Packed 781 r0781Den 1536 768 404 1440 25 r0781Part2 r0781Part3
private theorem r0781S0N2708 : Budget r0781Packed 781 r0781Den 0 2708 2843 := @join r0781Packed 781 r0781Den 0 1536 1172 1378 1465 r0781S0N1536 r0781S1536N1172
theorem r0781 : (∑ j : Row, |coeff 781 j|) ≤ 8/10^11 :=
  close_row 781 (p:=r0781Packed) (d:=r0781Den) (b:=2843) r0781Bits r0781Scale (by decide) r0781S0N2708
#print axioms r0781
end HopfSpec.MixedReport.FrozenRows.RowBatch
