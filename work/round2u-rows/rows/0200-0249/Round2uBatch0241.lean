import Round2uBatch0241P0
import Round2uBatch0241P1
import Round2uBatch0241P2
import Round2uBatch0241P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0241S0N1536 : Budget r0241Packed 241 r0241Den 0 1536 2242 := @join r0241Packed 241 r0241Den 0 768 768 896 1346 r0241Part0 r0241Part1
private theorem r0241S1536N1172 : Budget r0241Packed 241 r0241Den 1536 1172 1516 := @join r0241Packed 241 r0241Den 1536 768 404 1491 25 r0241Part2 r0241Part3
private theorem r0241S0N2708 : Budget r0241Packed 241 r0241Den 0 2708 3758 := @join r0241Packed 241 r0241Den 0 1536 1172 2242 1516 r0241S0N1536 r0241S1536N1172
theorem r0241 : (∑ j : Row, |coeff 241 j|) ≤ 8/10^11 :=
  close_row 241 (p:=r0241Packed) (d:=r0241Den) (b:=3758) r0241Bits r0241Scale (by decide) r0241S0N2708
#print axioms r0241
end HopfSpec.MixedReport.FrozenRows.RowBatch
