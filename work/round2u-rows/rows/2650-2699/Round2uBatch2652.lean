import Round2uBatch2652P0
import Round2uBatch2652P1
import Round2uBatch2652P2
import Round2uBatch2652P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2652S0N1536 : Budget r2652Packed 2652 r2652Den 0 1536 96 := @join r2652Packed 2652 r2652Den 0 768 768 48 48 r2652Part0 r2652Part1
private theorem r2652S1536N1172 : Budget r2652Packed 2652 r2652Den 1536 1172 385 := @join r2652Packed 2652 r2652Den 1536 768 404 48 337 r2652Part2 r2652Part3
private theorem r2652S0N2708 : Budget r2652Packed 2652 r2652Den 0 2708 481 := @join r2652Packed 2652 r2652Den 0 1536 1172 96 385 r2652S0N1536 r2652S1536N1172
theorem r2652 : (∑ j : Row, |coeff 2652 j|) ≤ 8/10^11 :=
  close_row 2652 (p:=r2652Packed) (d:=r2652Den) (b:=481) r2652Bits r2652Scale (by decide) r2652S0N2708
#print axioms r2652
end HopfSpec.MixedReport.FrozenRows.RowBatch
