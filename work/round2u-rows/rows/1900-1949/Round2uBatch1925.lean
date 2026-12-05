import Round2uBatch1925P0
import Round2uBatch1925P1
import Round2uBatch1925P2
import Round2uBatch1925P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1925S0N1536 : Budget r1925Packed 1925 r1925Den 0 1536 96 := @join r1925Packed 1925 r1925Den 0 768 768 48 48 r1925Part0 r1925Part1
private theorem r1925S1536N1172 : Budget r1925Packed 1925 r1925Den 1536 1172 568 := @join r1925Packed 1925 r1925Den 1536 768 404 543 25 r1925Part2 r1925Part3
private theorem r1925S0N2708 : Budget r1925Packed 1925 r1925Den 0 2708 664 := @join r1925Packed 1925 r1925Den 0 1536 1172 96 568 r1925S0N1536 r1925S1536N1172
theorem r1925 : (∑ j : Row, |coeff 1925 j|) ≤ 8/10^11 :=
  close_row 1925 (p:=r1925Packed) (d:=r1925Den) (b:=664) r1925Bits r1925Scale (by decide) r1925S0N2708
#print axioms r1925
end HopfSpec.MixedReport.FrozenRows.RowBatch
