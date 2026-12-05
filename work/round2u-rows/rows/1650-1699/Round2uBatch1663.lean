import Round2uBatch1663P0
import Round2uBatch1663P1
import Round2uBatch1663P2
import Round2uBatch1663P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1663S0N1536 : Budget r1663Packed 1663 r1663Den 0 1536 96 := @join r1663Packed 1663 r1663Den 0 768 768 48 48 r1663Part0 r1663Part1
private theorem r1663S1536N1172 : Budget r1663Packed 1663 r1663Den 1536 1172 681 := @join r1663Packed 1663 r1663Den 1536 768 404 656 25 r1663Part2 r1663Part3
private theorem r1663S0N2708 : Budget r1663Packed 1663 r1663Den 0 2708 777 := @join r1663Packed 1663 r1663Den 0 1536 1172 96 681 r1663S0N1536 r1663S1536N1172
theorem r1663 : (∑ j : Row, |coeff 1663 j|) ≤ 8/10^11 :=
  close_row 1663 (p:=r1663Packed) (d:=r1663Den) (b:=777) r1663Bits r1663Scale (by decide) r1663S0N2708
#print axioms r1663
end HopfSpec.MixedReport.FrozenRows.RowBatch
