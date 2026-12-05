import Round2uBatch1783P0
import Round2uBatch1783P1
import Round2uBatch1783P2
import Round2uBatch1783P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1783S0N1536 : Budget r1783Packed 1783 r1783Den 0 1536 96 := @join r1783Packed 1783 r1783Den 0 768 768 48 48 r1783Part0 r1783Part1
private theorem r1783S1536N1172 : Budget r1783Packed 1783 r1783Den 1536 1172 605 := @join r1783Packed 1783 r1783Den 1536 768 404 580 25 r1783Part2 r1783Part3
private theorem r1783S0N2708 : Budget r1783Packed 1783 r1783Den 0 2708 701 := @join r1783Packed 1783 r1783Den 0 1536 1172 96 605 r1783S0N1536 r1783S1536N1172
theorem r1783 : (∑ j : Row, |coeff 1783 j|) ≤ 8/10^11 :=
  close_row 1783 (p:=r1783Packed) (d:=r1783Den) (b:=701) r1783Bits r1783Scale (by decide) r1783S0N2708
#print axioms r1783
end HopfSpec.MixedReport.FrozenRows.RowBatch
