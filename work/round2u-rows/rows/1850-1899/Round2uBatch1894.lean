import Round2uBatch1894P0
import Round2uBatch1894P1
import Round2uBatch1894P2
import Round2uBatch1894P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1894S0N1536 : Budget r1894Packed 1894 r1894Den 0 1536 96 := @join r1894Packed 1894 r1894Den 0 768 768 48 48 r1894Part0 r1894Part1
private theorem r1894S1536N1172 : Budget r1894Packed 1894 r1894Den 1536 1172 1198 := @join r1894Packed 1894 r1894Den 1536 768 404 1171 27 r1894Part2 r1894Part3
private theorem r1894S0N2708 : Budget r1894Packed 1894 r1894Den 0 2708 1294 := @join r1894Packed 1894 r1894Den 0 1536 1172 96 1198 r1894S0N1536 r1894S1536N1172
theorem r1894 : (∑ j : Row, |coeff 1894 j|) ≤ 8/10^11 :=
  close_row 1894 (p:=r1894Packed) (d:=r1894Den) (b:=1294) r1894Bits r1894Scale (by decide) r1894S0N2708
#print axioms r1894
end HopfSpec.MixedReport.FrozenRows.RowBatch
