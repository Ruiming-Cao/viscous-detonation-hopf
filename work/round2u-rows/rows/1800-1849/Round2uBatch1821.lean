import Round2uBatch1821P0
import Round2uBatch1821P1
import Round2uBatch1821P2
import Round2uBatch1821P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1821S0N1536 : Budget r1821Packed 1821 r1821Den 0 1536 96 := @join r1821Packed 1821 r1821Den 0 768 768 48 48 r1821Part0 r1821Part1
private theorem r1821S1536N1172 : Budget r1821Packed 1821 r1821Den 1536 1172 806 := @join r1821Packed 1821 r1821Den 1536 768 404 781 25 r1821Part2 r1821Part3
private theorem r1821S0N2708 : Budget r1821Packed 1821 r1821Den 0 2708 902 := @join r1821Packed 1821 r1821Den 0 1536 1172 96 806 r1821S0N1536 r1821S1536N1172
theorem r1821 : (∑ j : Row, |coeff 1821 j|) ≤ 8/10^11 :=
  close_row 1821 (p:=r1821Packed) (d:=r1821Den) (b:=902) r1821Bits r1821Scale (by decide) r1821S0N2708
#print axioms r1821
end HopfSpec.MixedReport.FrozenRows.RowBatch
