import Round2uBatch1836P0
import Round2uBatch1836P1
import Round2uBatch1836P2
import Round2uBatch1836P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1836S0N1536 : Budget r1836Packed 1836 r1836Den 0 1536 96 := @join r1836Packed 1836 r1836Den 0 768 768 48 48 r1836Part0 r1836Part1
private theorem r1836S1536N1172 : Budget r1836Packed 1836 r1836Den 1536 1172 391 := @join r1836Packed 1836 r1836Den 1536 768 404 366 25 r1836Part2 r1836Part3
private theorem r1836S0N2708 : Budget r1836Packed 1836 r1836Den 0 2708 487 := @join r1836Packed 1836 r1836Den 0 1536 1172 96 391 r1836S0N1536 r1836S1536N1172
theorem r1836 : (∑ j : Row, |coeff 1836 j|) ≤ 8/10^11 :=
  close_row 1836 (p:=r1836Packed) (d:=r1836Den) (b:=487) r1836Bits r1836Scale (by decide) r1836S0N2708
#print axioms r1836
end HopfSpec.MixedReport.FrozenRows.RowBatch
