import Round2uBatch1957P0
import Round2uBatch1957P1
import Round2uBatch1957P2
import Round2uBatch1957P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1957S0N1536 : Budget r1957Packed 1957 r1957Den 0 1536 96 := @join r1957Packed 1957 r1957Den 0 768 768 48 48 r1957Part0 r1957Part1
private theorem r1957S1536N1172 : Budget r1957Packed 1957 r1957Den 1536 1172 569 := @join r1957Packed 1957 r1957Den 1536 768 404 544 25 r1957Part2 r1957Part3
private theorem r1957S0N2708 : Budget r1957Packed 1957 r1957Den 0 2708 665 := @join r1957Packed 1957 r1957Den 0 1536 1172 96 569 r1957S0N1536 r1957S1536N1172
theorem r1957 : (∑ j : Row, |coeff 1957 j|) ≤ 8/10^11 :=
  close_row 1957 (p:=r1957Packed) (d:=r1957Den) (b:=665) r1957Bits r1957Scale (by decide) r1957S0N2708
#print axioms r1957
end HopfSpec.MixedReport.FrozenRows.RowBatch
