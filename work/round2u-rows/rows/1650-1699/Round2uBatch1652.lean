import Round2uBatch1652P0
import Round2uBatch1652P1
import Round2uBatch1652P2
import Round2uBatch1652P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1652S0N1536 : Budget r1652Packed 1652 r1652Den 0 1536 96 := @join r1652Packed 1652 r1652Den 0 768 768 48 48 r1652Part0 r1652Part1
private theorem r1652S1536N1172 : Budget r1652Packed 1652 r1652Den 1536 1172 505 := @join r1652Packed 1652 r1652Den 1536 768 404 480 25 r1652Part2 r1652Part3
private theorem r1652S0N2708 : Budget r1652Packed 1652 r1652Den 0 2708 601 := @join r1652Packed 1652 r1652Den 0 1536 1172 96 505 r1652S0N1536 r1652S1536N1172
theorem r1652 : (∑ j : Row, |coeff 1652 j|) ≤ 8/10^11 :=
  close_row 1652 (p:=r1652Packed) (d:=r1652Den) (b:=601) r1652Bits r1652Scale (by decide) r1652S0N2708
#print axioms r1652
end HopfSpec.MixedReport.FrozenRows.RowBatch
