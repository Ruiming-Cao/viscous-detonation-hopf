import Round2uBatch1970P0
import Round2uBatch1970P1
import Round2uBatch1970P2
import Round2uBatch1970P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1970S0N1536 : Budget r1970Packed 1970 r1970Den 0 1536 96 := @join r1970Packed 1970 r1970Den 0 768 768 48 48 r1970Part0 r1970Part1
private theorem r1970S1536N1172 : Budget r1970Packed 1970 r1970Den 1536 1172 853 := @join r1970Packed 1970 r1970Den 1536 768 404 826 27 r1970Part2 r1970Part3
private theorem r1970S0N2708 : Budget r1970Packed 1970 r1970Den 0 2708 949 := @join r1970Packed 1970 r1970Den 0 1536 1172 96 853 r1970S0N1536 r1970S1536N1172
theorem r1970 : (∑ j : Row, |coeff 1970 j|) ≤ 8/10^11 :=
  close_row 1970 (p:=r1970Packed) (d:=r1970Den) (b:=949) r1970Bits r1970Scale (by decide) r1970S0N2708
#print axioms r1970
end HopfSpec.MixedReport.FrozenRows.RowBatch
