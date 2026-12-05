import Round2uBatch1398P0
import Round2uBatch1398P1
import Round2uBatch1398P2
import Round2uBatch1398P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1398S0N1536 : Budget r1398Packed 1398 r1398Den 0 1536 619 := @join r1398Packed 1398 r1398Den 0 768 768 48 571 r1398Part0 r1398Part1
private theorem r1398S1536N1172 : Budget r1398Packed 1398 r1398Den 1536 1172 2502 := @join r1398Packed 1398 r1398Den 1536 768 404 2477 25 r1398Part2 r1398Part3
private theorem r1398S0N2708 : Budget r1398Packed 1398 r1398Den 0 2708 3121 := @join r1398Packed 1398 r1398Den 0 1536 1172 619 2502 r1398S0N1536 r1398S1536N1172
theorem r1398 : (∑ j : Row, |coeff 1398 j|) ≤ 8/10^11 :=
  close_row 1398 (p:=r1398Packed) (d:=r1398Den) (b:=3121) r1398Bits r1398Scale (by decide) r1398S0N2708
#print axioms r1398
end HopfSpec.MixedReport.FrozenRows.RowBatch
