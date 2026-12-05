import Round2uBatch0864P0
import Round2uBatch0864P1
import Round2uBatch0864P2
import Round2uBatch0864P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0864S0N1536 : Budget r0864Packed 864 r0864Den 0 1536 554 := @join r0864Packed 864 r0864Den 0 768 768 48 506 r0864Part0 r0864Part1
private theorem r0864S1536N1172 : Budget r0864Packed 864 r0864Den 1536 1172 666 := @join r0864Packed 864 r0864Den 1536 768 404 641 25 r0864Part2 r0864Part3
private theorem r0864S0N2708 : Budget r0864Packed 864 r0864Den 0 2708 1220 := @join r0864Packed 864 r0864Den 0 1536 1172 554 666 r0864S0N1536 r0864S1536N1172
theorem r0864 : (∑ j : Row, |coeff 864 j|) ≤ 8/10^11 :=
  close_row 864 (p:=r0864Packed) (d:=r0864Den) (b:=1220) r0864Bits r0864Scale (by decide) r0864S0N2708
#print axioms r0864
end HopfSpec.MixedReport.FrozenRows.RowBatch
