import Round2uBatch1055P0
import Round2uBatch1055P1
import Round2uBatch1055P2
import Round2uBatch1055P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1055S0N1536 : Budget r1055Packed 1055 r1055Den 0 1536 628 := @join r1055Packed 1055 r1055Den 0 768 768 48 580 r1055Part0 r1055Part1
private theorem r1055S1536N1172 : Budget r1055Packed 1055 r1055Den 1536 1172 770 := @join r1055Packed 1055 r1055Den 1536 768 404 745 25 r1055Part2 r1055Part3
private theorem r1055S0N2708 : Budget r1055Packed 1055 r1055Den 0 2708 1398 := @join r1055Packed 1055 r1055Den 0 1536 1172 628 770 r1055S0N1536 r1055S1536N1172
theorem r1055 : (∑ j : Row, |coeff 1055 j|) ≤ 8/10^11 :=
  close_row 1055 (p:=r1055Packed) (d:=r1055Den) (b:=1398) r1055Bits r1055Scale (by decide) r1055S0N2708
#print axioms r1055
end HopfSpec.MixedReport.FrozenRows.RowBatch
