import Round2uBatch1049P0
import Round2uBatch1049P1
import Round2uBatch1049P2
import Round2uBatch1049P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1049S0N1536 : Budget r1049Packed 1049 r1049Den 0 1536 926 := @join r1049Packed 1049 r1049Den 0 768 768 48 878 r1049Part0 r1049Part1
private theorem r1049S1536N1172 : Budget r1049Packed 1049 r1049Den 1536 1172 1365 := @join r1049Packed 1049 r1049Den 1536 768 404 1340 25 r1049Part2 r1049Part3
private theorem r1049S0N2708 : Budget r1049Packed 1049 r1049Den 0 2708 2291 := @join r1049Packed 1049 r1049Den 0 1536 1172 926 1365 r1049S0N1536 r1049S1536N1172
theorem r1049 : (∑ j : Row, |coeff 1049 j|) ≤ 8/10^11 :=
  close_row 1049 (p:=r1049Packed) (d:=r1049Den) (b:=2291) r1049Bits r1049Scale (by decide) r1049S0N2708
#print axioms r1049
end HopfSpec.MixedReport.FrozenRows.RowBatch
