import Round2uBatch1142P0
import Round2uBatch1142P1
import Round2uBatch1142P2
import Round2uBatch1142P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1142S0N1536 : Budget r1142Packed 1142 r1142Den 0 1536 1278 := @join r1142Packed 1142 r1142Den 0 768 768 48 1230 r1142Part0 r1142Part1
private theorem r1142S1536N1172 : Budget r1142Packed 1142 r1142Den 1536 1172 2360 := @join r1142Packed 1142 r1142Den 1536 768 404 2335 25 r1142Part2 r1142Part3
private theorem r1142S0N2708 : Budget r1142Packed 1142 r1142Den 0 2708 3638 := @join r1142Packed 1142 r1142Den 0 1536 1172 1278 2360 r1142S0N1536 r1142S1536N1172
theorem r1142 : (∑ j : Row, |coeff 1142 j|) ≤ 8/10^11 :=
  close_row 1142 (p:=r1142Packed) (d:=r1142Den) (b:=3638) r1142Bits r1142Scale (by decide) r1142S0N2708
#print axioms r1142
end HopfSpec.MixedReport.FrozenRows.RowBatch
