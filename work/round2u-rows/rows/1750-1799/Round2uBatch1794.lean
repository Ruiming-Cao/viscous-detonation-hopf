import Round2uBatch1794P0
import Round2uBatch1794P1
import Round2uBatch1794P2
import Round2uBatch1794P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1794S0N1536 : Budget r1794Packed 1794 r1794Den 0 1536 96 := @join r1794Packed 1794 r1794Den 0 768 768 48 48 r1794Part0 r1794Part1
private theorem r1794S1536N1172 : Budget r1794Packed 1794 r1794Den 1536 1172 1561 := @join r1794Packed 1794 r1794Den 1536 768 404 1536 25 r1794Part2 r1794Part3
private theorem r1794S0N2708 : Budget r1794Packed 1794 r1794Den 0 2708 1657 := @join r1794Packed 1794 r1794Den 0 1536 1172 96 1561 r1794S0N1536 r1794S1536N1172
theorem r1794 : (∑ j : Row, |coeff 1794 j|) ≤ 8/10^11 :=
  close_row 1794 (p:=r1794Packed) (d:=r1794Den) (b:=1657) r1794Bits r1794Scale (by decide) r1794S0N2708
#print axioms r1794
end HopfSpec.MixedReport.FrozenRows.RowBatch
