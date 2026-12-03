import Round2uBatch0067P0
import Round2uBatch0067P1
import Round2uBatch0067P2
import Round2uBatch0067P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0067S0N1536 : Budget r0067Packed 67 r0067Den 0 1536 1491 := @join r0067Packed 67 r0067Den 0 768 768 711 780 r0067Part0 r0067Part1
private theorem r0067S1536N1172 : Budget r0067Packed 67 r0067Den 1536 1172 803 := @join r0067Packed 67 r0067Den 1536 768 404 778 25 r0067Part2 r0067Part3
private theorem r0067S0N2708 : Budget r0067Packed 67 r0067Den 0 2708 2294 := @join r0067Packed 67 r0067Den 0 1536 1172 1491 803 r0067S0N1536 r0067S1536N1172
theorem r0067 : (∑ j : Row, |coeff 67 j|) ≤ 8/10^11 :=
  close_row 67 (p:=r0067Packed) (d:=r0067Den) (b:=2294) r0067Bits r0067Scale (by decide) r0067S0N2708
#print axioms r0067
end HopfSpec.MixedReport.FrozenRows.RowBatch
