import Round2uBatch1645P0
import Round2uBatch1645P1
import Round2uBatch1645P2
import Round2uBatch1645P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1645S0N1536 : Budget r1645Packed 1645 r1645Den 0 1536 96 := @join r1645Packed 1645 r1645Den 0 768 768 48 48 r1645Part0 r1645Part1
private theorem r1645S1536N1172 : Budget r1645Packed 1645 r1645Den 1536 1172 1284 := @join r1645Packed 1645 r1645Den 1536 768 404 1259 25 r1645Part2 r1645Part3
private theorem r1645S0N2708 : Budget r1645Packed 1645 r1645Den 0 2708 1380 := @join r1645Packed 1645 r1645Den 0 1536 1172 96 1284 r1645S0N1536 r1645S1536N1172
theorem r1645 : (∑ j : Row, |coeff 1645 j|) ≤ 8/10^11 :=
  close_row 1645 (p:=r1645Packed) (d:=r1645Den) (b:=1380) r1645Bits r1645Scale (by decide) r1645S0N2708
#print axioms r1645
end HopfSpec.MixedReport.FrozenRows.RowBatch
