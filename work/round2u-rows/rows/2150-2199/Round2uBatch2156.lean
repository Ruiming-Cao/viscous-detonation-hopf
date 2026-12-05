import Round2uBatch2156P0
import Round2uBatch2156P1
import Round2uBatch2156P2
import Round2uBatch2156P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2156S0N1536 : Budget r2156Packed 2156 r2156Den 0 1536 96 := @join r2156Packed 2156 r2156Den 0 768 768 48 48 r2156Part0 r2156Part1
private theorem r2156S1536N1172 : Budget r2156Packed 2156 r2156Den 1536 1172 112 := @join r2156Packed 2156 r2156Den 1536 768 404 87 25 r2156Part2 r2156Part3
private theorem r2156S0N2708 : Budget r2156Packed 2156 r2156Den 0 2708 208 := @join r2156Packed 2156 r2156Den 0 1536 1172 96 112 r2156S0N1536 r2156S1536N1172
theorem r2156 : (∑ j : Row, |coeff 2156 j|) ≤ 8/10^11 :=
  close_row 2156 (p:=r2156Packed) (d:=r2156Den) (b:=208) r2156Bits r2156Scale (by decide) r2156S0N2708
#print axioms r2156
end HopfSpec.MixedReport.FrozenRows.RowBatch
