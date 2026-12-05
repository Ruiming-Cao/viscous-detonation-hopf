import Round2uBatch1693P0
import Round2uBatch1693P1
import Round2uBatch1693P2
import Round2uBatch1693P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1693S0N1536 : Budget r1693Packed 1693 r1693Den 0 1536 96 := @join r1693Packed 1693 r1693Den 0 768 768 48 48 r1693Part0 r1693Part1
private theorem r1693S1536N1172 : Budget r1693Packed 1693 r1693Den 1536 1172 1053 := @join r1693Packed 1693 r1693Den 1536 768 404 1028 25 r1693Part2 r1693Part3
private theorem r1693S0N2708 : Budget r1693Packed 1693 r1693Den 0 2708 1149 := @join r1693Packed 1693 r1693Den 0 1536 1172 96 1053 r1693S0N1536 r1693S1536N1172
theorem r1693 : (∑ j : Row, |coeff 1693 j|) ≤ 8/10^11 :=
  close_row 1693 (p:=r1693Packed) (d:=r1693Den) (b:=1149) r1693Bits r1693Scale (by decide) r1693S0N2708
#print axioms r1693
end HopfSpec.MixedReport.FrozenRows.RowBatch
