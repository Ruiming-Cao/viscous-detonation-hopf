import Round2uBatch1960P0
import Round2uBatch1960P1
import Round2uBatch1960P2
import Round2uBatch1960P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1960S0N1536 : Budget r1960Packed 1960 r1960Den 0 1536 96 := @join r1960Packed 1960 r1960Den 0 768 768 48 48 r1960Part0 r1960Part1
private theorem r1960S1536N1172 : Budget r1960Packed 1960 r1960Den 1536 1172 264 := @join r1960Packed 1960 r1960Den 1536 768 404 239 25 r1960Part2 r1960Part3
private theorem r1960S0N2708 : Budget r1960Packed 1960 r1960Den 0 2708 360 := @join r1960Packed 1960 r1960Den 0 1536 1172 96 264 r1960S0N1536 r1960S1536N1172
theorem r1960 : (∑ j : Row, |coeff 1960 j|) ≤ 8/10^11 :=
  close_row 1960 (p:=r1960Packed) (d:=r1960Den) (b:=360) r1960Bits r1960Scale (by decide) r1960S0N2708
#print axioms r1960
end HopfSpec.MixedReport.FrozenRows.RowBatch
