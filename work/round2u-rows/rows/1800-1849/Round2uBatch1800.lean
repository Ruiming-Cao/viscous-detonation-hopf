import Round2uBatch1800P0
import Round2uBatch1800P1
import Round2uBatch1800P2
import Round2uBatch1800P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1800S0N1536 : Budget r1800Packed 1800 r1800Den 0 1536 96 := @join r1800Packed 1800 r1800Den 0 768 768 48 48 r1800Part0 r1800Part1
private theorem r1800S1536N1172 : Budget r1800Packed 1800 r1800Den 1536 1172 411 := @join r1800Packed 1800 r1800Den 1536 768 404 386 25 r1800Part2 r1800Part3
private theorem r1800S0N2708 : Budget r1800Packed 1800 r1800Den 0 2708 507 := @join r1800Packed 1800 r1800Den 0 1536 1172 96 411 r1800S0N1536 r1800S1536N1172
theorem r1800 : (∑ j : Row, |coeff 1800 j|) ≤ 8/10^11 :=
  close_row 1800 (p:=r1800Packed) (d:=r1800Den) (b:=507) r1800Bits r1800Scale (by decide) r1800S0N2708
#print axioms r1800
end HopfSpec.MixedReport.FrozenRows.RowBatch
