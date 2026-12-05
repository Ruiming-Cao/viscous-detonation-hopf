import Round2uBatch1252P0
import Round2uBatch1252P1
import Round2uBatch1252P2
import Round2uBatch1252P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1252S0N1536 : Budget r1252Packed 1252 r1252Den 0 1536 312 := @join r1252Packed 1252 r1252Den 0 768 768 48 264 r1252Part0 r1252Part1
private theorem r1252S1536N1172 : Budget r1252Packed 1252 r1252Den 1536 1172 624 := @join r1252Packed 1252 r1252Den 1536 768 404 599 25 r1252Part2 r1252Part3
private theorem r1252S0N2708 : Budget r1252Packed 1252 r1252Den 0 2708 936 := @join r1252Packed 1252 r1252Den 0 1536 1172 312 624 r1252S0N1536 r1252S1536N1172
theorem r1252 : (∑ j : Row, |coeff 1252 j|) ≤ 8/10^11 :=
  close_row 1252 (p:=r1252Packed) (d:=r1252Den) (b:=936) r1252Bits r1252Scale (by decide) r1252S0N2708
#print axioms r1252
end HopfSpec.MixedReport.FrozenRows.RowBatch
