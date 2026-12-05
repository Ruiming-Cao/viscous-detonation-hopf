import Round2uBatch2663P0
import Round2uBatch2663P1
import Round2uBatch2663P2
import Round2uBatch2663P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2663S0N1536 : Budget r2663Packed 2663 r2663Den 0 1536 96 := @join r2663Packed 2663 r2663Den 0 768 768 48 48 r2663Part0 r2663Part1
private theorem r2663S1536N1172 : Budget r2663Packed 2663 r2663Den 1536 1172 1004 := @join r2663Packed 2663 r2663Den 1536 768 404 48 956 r2663Part2 r2663Part3
private theorem r2663S0N2708 : Budget r2663Packed 2663 r2663Den 0 2708 1100 := @join r2663Packed 2663 r2663Den 0 1536 1172 96 1004 r2663S0N1536 r2663S1536N1172
theorem r2663 : (∑ j : Row, |coeff 2663 j|) ≤ 8/10^11 :=
  close_row 2663 (p:=r2663Packed) (d:=r2663Den) (b:=1100) r2663Bits r2663Scale (by decide) r2663S0N2708
#print axioms r2663
end HopfSpec.MixedReport.FrozenRows.RowBatch
