import Round2uBatch2017P0
import Round2uBatch2017P1
import Round2uBatch2017P2
import Round2uBatch2017P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2017S0N1536 : Budget r2017Packed 2017 r2017Den 0 1536 96 := @join r2017Packed 2017 r2017Den 0 768 768 48 48 r2017Part0 r2017Part1
private theorem r2017S1536N1172 : Budget r2017Packed 2017 r2017Den 1536 1172 456 := @join r2017Packed 2017 r2017Den 1536 768 404 431 25 r2017Part2 r2017Part3
private theorem r2017S0N2708 : Budget r2017Packed 2017 r2017Den 0 2708 552 := @join r2017Packed 2017 r2017Den 0 1536 1172 96 456 r2017S0N1536 r2017S1536N1172
theorem r2017 : (∑ j : Row, |coeff 2017 j|) ≤ 8/10^11 :=
  close_row 2017 (p:=r2017Packed) (d:=r2017Den) (b:=552) r2017Bits r2017Scale (by decide) r2017S0N2708
#print axioms r2017
end HopfSpec.MixedReport.FrozenRows.RowBatch
