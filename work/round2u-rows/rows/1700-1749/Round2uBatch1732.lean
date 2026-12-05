import Round2uBatch1732P0
import Round2uBatch1732P1
import Round2uBatch1732P2
import Round2uBatch1732P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1732S0N1536 : Budget r1732Packed 1732 r1732Den 0 1536 96 := @join r1732Packed 1732 r1732Den 0 768 768 48 48 r1732Part0 r1732Part1
private theorem r1732S1536N1172 : Budget r1732Packed 1732 r1732Den 1536 1172 468 := @join r1732Packed 1732 r1732Den 1536 768 404 443 25 r1732Part2 r1732Part3
private theorem r1732S0N2708 : Budget r1732Packed 1732 r1732Den 0 2708 564 := @join r1732Packed 1732 r1732Den 0 1536 1172 96 468 r1732S0N1536 r1732S1536N1172
theorem r1732 : (∑ j : Row, |coeff 1732 j|) ≤ 8/10^11 :=
  close_row 1732 (p:=r1732Packed) (d:=r1732Den) (b:=564) r1732Bits r1732Scale (by decide) r1732S0N2708
#print axioms r1732
end HopfSpec.MixedReport.FrozenRows.RowBatch
