import Round2uBatch1911P0
import Round2uBatch1911P1
import Round2uBatch1911P2
import Round2uBatch1911P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1911S0N1536 : Budget r1911Packed 1911 r1911Den 0 1536 96 := @join r1911Packed 1911 r1911Den 0 768 768 48 48 r1911Part0 r1911Part1
private theorem r1911S1536N1172 : Budget r1911Packed 1911 r1911Den 1536 1172 425 := @join r1911Packed 1911 r1911Den 1536 768 404 400 25 r1911Part2 r1911Part3
private theorem r1911S0N2708 : Budget r1911Packed 1911 r1911Den 0 2708 521 := @join r1911Packed 1911 r1911Den 0 1536 1172 96 425 r1911S0N1536 r1911S1536N1172
theorem r1911 : (∑ j : Row, |coeff 1911 j|) ≤ 8/10^11 :=
  close_row 1911 (p:=r1911Packed) (d:=r1911Den) (b:=521) r1911Bits r1911Scale (by decide) r1911S0N2708
#print axioms r1911
end HopfSpec.MixedReport.FrozenRows.RowBatch
