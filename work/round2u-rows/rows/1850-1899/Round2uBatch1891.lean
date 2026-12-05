import Round2uBatch1891P0
import Round2uBatch1891P1
import Round2uBatch1891P2
import Round2uBatch1891P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1891S0N1536 : Budget r1891Packed 1891 r1891Den 0 1536 96 := @join r1891Packed 1891 r1891Den 0 768 768 48 48 r1891Part0 r1891Part1
private theorem r1891S1536N1172 : Budget r1891Packed 1891 r1891Den 1536 1172 445 := @join r1891Packed 1891 r1891Den 1536 768 404 420 25 r1891Part2 r1891Part3
private theorem r1891S0N2708 : Budget r1891Packed 1891 r1891Den 0 2708 541 := @join r1891Packed 1891 r1891Den 0 1536 1172 96 445 r1891S0N1536 r1891S1536N1172
theorem r1891 : (∑ j : Row, |coeff 1891 j|) ≤ 8/10^11 :=
  close_row 1891 (p:=r1891Packed) (d:=r1891Den) (b:=541) r1891Bits r1891Scale (by decide) r1891S0N2708
#print axioms r1891
end HopfSpec.MixedReport.FrozenRows.RowBatch
