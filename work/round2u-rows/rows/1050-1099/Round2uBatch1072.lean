import Round2uBatch1072P0
import Round2uBatch1072P1
import Round2uBatch1072P2
import Round2uBatch1072P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1072S0N1536 : Budget r1072Packed 1072 r1072Den 0 1536 418 := @join r1072Packed 1072 r1072Den 0 768 768 48 370 r1072Part0 r1072Part1
private theorem r1072S1536N1172 : Budget r1072Packed 1072 r1072Den 1536 1172 602 := @join r1072Packed 1072 r1072Den 1536 768 404 577 25 r1072Part2 r1072Part3
private theorem r1072S0N2708 : Budget r1072Packed 1072 r1072Den 0 2708 1020 := @join r1072Packed 1072 r1072Den 0 1536 1172 418 602 r1072S0N1536 r1072S1536N1172
theorem r1072 : (∑ j : Row, |coeff 1072 j|) ≤ 8/10^11 :=
  close_row 1072 (p:=r1072Packed) (d:=r1072Den) (b:=1020) r1072Bits r1072Scale (by decide) r1072S0N2708
#print axioms r1072
end HopfSpec.MixedReport.FrozenRows.RowBatch
