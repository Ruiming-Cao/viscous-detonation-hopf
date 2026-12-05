import Round2uBatch1478P0
import Round2uBatch1478P1
import Round2uBatch1478P2
import Round2uBatch1478P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1478S0N1536 : Budget r1478Packed 1478 r1478Den 0 1536 326 := @join r1478Packed 1478 r1478Den 0 768 768 48 278 r1478Part0 r1478Part1
private theorem r1478S1536N1172 : Budget r1478Packed 1478 r1478Den 1536 1172 2499 := @join r1478Packed 1478 r1478Den 1536 768 404 2474 25 r1478Part2 r1478Part3
private theorem r1478S0N2708 : Budget r1478Packed 1478 r1478Den 0 2708 2825 := @join r1478Packed 1478 r1478Den 0 1536 1172 326 2499 r1478S0N1536 r1478S1536N1172
theorem r1478 : (∑ j : Row, |coeff 1478 j|) ≤ 8/10^11 :=
  close_row 1478 (p:=r1478Packed) (d:=r1478Den) (b:=2825) r1478Bits r1478Scale (by decide) r1478S0N2708
#print axioms r1478
end HopfSpec.MixedReport.FrozenRows.RowBatch
