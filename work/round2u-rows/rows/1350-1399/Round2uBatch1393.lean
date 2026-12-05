import Round2uBatch1393P0
import Round2uBatch1393P1
import Round2uBatch1393P2
import Round2uBatch1393P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1393S0N1536 : Budget r1393Packed 1393 r1393Den 0 1536 368 := @join r1393Packed 1393 r1393Den 0 768 768 48 320 r1393Part0 r1393Part1
private theorem r1393S1536N1172 : Budget r1393Packed 1393 r1393Den 1536 1172 1395 := @join r1393Packed 1393 r1393Den 1536 768 404 1370 25 r1393Part2 r1393Part3
private theorem r1393S0N2708 : Budget r1393Packed 1393 r1393Den 0 2708 1763 := @join r1393Packed 1393 r1393Den 0 1536 1172 368 1395 r1393S0N1536 r1393S1536N1172
theorem r1393 : (∑ j : Row, |coeff 1393 j|) ≤ 8/10^11 :=
  close_row 1393 (p:=r1393Packed) (d:=r1393Den) (b:=1763) r1393Bits r1393Scale (by decide) r1393S0N2708
#print axioms r1393
end HopfSpec.MixedReport.FrozenRows.RowBatch
