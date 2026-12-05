import Round2uBatch2072P0
import Round2uBatch2072P1
import Round2uBatch2072P2
import Round2uBatch2072P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2072S0N1536 : Budget r2072Packed 2072 r2072Den 0 1536 96 := @join r2072Packed 2072 r2072Den 0 768 768 48 48 r2072Part0 r2072Part1
private theorem r2072S1536N1172 : Budget r2072Packed 2072 r2072Den 1536 1172 180 := @join r2072Packed 2072 r2072Den 1536 768 404 155 25 r2072Part2 r2072Part3
private theorem r2072S0N2708 : Budget r2072Packed 2072 r2072Den 0 2708 276 := @join r2072Packed 2072 r2072Den 0 1536 1172 96 180 r2072S0N1536 r2072S1536N1172
theorem r2072 : (∑ j : Row, |coeff 2072 j|) ≤ 8/10^11 :=
  close_row 2072 (p:=r2072Packed) (d:=r2072Den) (b:=276) r2072Bits r2072Scale (by decide) r2072S0N2708
#print axioms r2072
end HopfSpec.MixedReport.FrozenRows.RowBatch
