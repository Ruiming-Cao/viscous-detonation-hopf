import Round2uBatch1964P0
import Round2uBatch1964P1
import Round2uBatch1964P2
import Round2uBatch1964P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1964S0N1536 : Budget r1964Packed 1964 r1964Den 0 1536 96 := @join r1964Packed 1964 r1964Den 0 768 768 48 48 r1964Part0 r1964Part1
private theorem r1964S1536N1172 : Budget r1964Packed 1964 r1964Den 1536 1172 258 := @join r1964Packed 1964 r1964Den 1536 768 404 233 25 r1964Part2 r1964Part3
private theorem r1964S0N2708 : Budget r1964Packed 1964 r1964Den 0 2708 354 := @join r1964Packed 1964 r1964Den 0 1536 1172 96 258 r1964S0N1536 r1964S1536N1172
theorem r1964 : (∑ j : Row, |coeff 1964 j|) ≤ 8/10^11 :=
  close_row 1964 (p:=r1964Packed) (d:=r1964Den) (b:=354) r1964Bits r1964Scale (by decide) r1964S0N2708
#print axioms r1964
end HopfSpec.MixedReport.FrozenRows.RowBatch
