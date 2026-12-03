import Round2uBatch0072P0
import Round2uBatch0072P1
import Round2uBatch0072P2
import Round2uBatch0072P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0072S0N1536 : Budget r0072Packed 72 r0072Den 0 1536 1103 := @join r0072Packed 72 r0072Den 0 768 768 500 603 r0072Part0 r0072Part1
private theorem r0072S1536N1172 : Budget r0072Packed 72 r0072Den 1536 1172 570 := @join r0072Packed 72 r0072Den 1536 768 404 545 25 r0072Part2 r0072Part3
private theorem r0072S0N2708 : Budget r0072Packed 72 r0072Den 0 2708 1673 := @join r0072Packed 72 r0072Den 0 1536 1172 1103 570 r0072S0N1536 r0072S1536N1172
theorem r0072 : (∑ j : Row, |coeff 72 j|) ≤ 8/10^11 :=
  close_row 72 (p:=r0072Packed) (d:=r0072Den) (b:=1673) r0072Bits r0072Scale (by decide) r0072S0N2708
#print axioms r0072
end HopfSpec.MixedReport.FrozenRows.RowBatch
