import Round2uBatch2191P0
import Round2uBatch2191P1
import Round2uBatch2191P2
import Round2uBatch2191P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2191S0N1536 : Budget r2191Packed 2191 r2191Den 0 1536 96 := @join r2191Packed 2191 r2191Den 0 768 768 48 48 r2191Part0 r2191Part1
private theorem r2191S1536N1172 : Budget r2191Packed 2191 r2191Den 1536 1172 185 := @join r2191Packed 2191 r2191Den 1536 768 404 160 25 r2191Part2 r2191Part3
private theorem r2191S0N2708 : Budget r2191Packed 2191 r2191Den 0 2708 281 := @join r2191Packed 2191 r2191Den 0 1536 1172 96 185 r2191S0N1536 r2191S1536N1172
theorem r2191 : (∑ j : Row, |coeff 2191 j|) ≤ 8/10^11 :=
  close_row 2191 (p:=r2191Packed) (d:=r2191Den) (b:=281) r2191Bits r2191Scale (by decide) r2191S0N2708
#print axioms r2191
end HopfSpec.MixedReport.FrozenRows.RowBatch
