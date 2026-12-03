import Round2uBatch0689P0
import Round2uBatch0689P1
import Round2uBatch0689P2
import Round2uBatch0689P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0689S0N1536 : Budget r0689Packed 689 r0689Den 0 1536 1592 := @join r0689Packed 689 r0689Den 0 768 768 197 1395 r0689Part0 r0689Part1
private theorem r0689S1536N1172 : Budget r0689Packed 689 r0689Den 1536 1172 1358 := @join r0689Packed 689 r0689Den 1536 768 404 1333 25 r0689Part2 r0689Part3
private theorem r0689S0N2708 : Budget r0689Packed 689 r0689Den 0 2708 2950 := @join r0689Packed 689 r0689Den 0 1536 1172 1592 1358 r0689S0N1536 r0689S1536N1172
theorem r0689 : (∑ j : Row, |coeff 689 j|) ≤ 8/10^11 :=
  close_row 689 (p:=r0689Packed) (d:=r0689Den) (b:=2950) r0689Bits r0689Scale (by decide) r0689S0N2708
#print axioms r0689
end HopfSpec.MixedReport.FrozenRows.RowBatch
