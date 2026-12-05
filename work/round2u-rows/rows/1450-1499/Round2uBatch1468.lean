import Round2uBatch1468P0
import Round2uBatch1468P1
import Round2uBatch1468P2
import Round2uBatch1468P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1468S0N1536 : Budget r1468Packed 1468 r1468Den 0 1536 146 := @join r1468Packed 1468 r1468Den 0 768 768 48 98 r1468Part0 r1468Part1
private theorem r1468S1536N1172 : Budget r1468Packed 1468 r1468Den 1536 1172 595 := @join r1468Packed 1468 r1468Den 1536 768 404 570 25 r1468Part2 r1468Part3
private theorem r1468S0N2708 : Budget r1468Packed 1468 r1468Den 0 2708 741 := @join r1468Packed 1468 r1468Den 0 1536 1172 146 595 r1468S0N1536 r1468S1536N1172
theorem r1468 : (∑ j : Row, |coeff 1468 j|) ≤ 8/10^11 :=
  close_row 1468 (p:=r1468Packed) (d:=r1468Den) (b:=741) r1468Bits r1468Scale (by decide) r1468S0N2708
#print axioms r1468
end HopfSpec.MixedReport.FrozenRows.RowBatch
