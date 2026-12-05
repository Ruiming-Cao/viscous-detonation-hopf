import Round2uBatch2299P0
import Round2uBatch2299P1
import Round2uBatch2299P2
import Round2uBatch2299P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2299S0N1536 : Budget r2299Packed 2299 r2299Den 0 1536 96 := @join r2299Packed 2299 r2299Den 0 768 768 48 48 r2299Part0 r2299Part1
private theorem r2299S1536N1172 : Budget r2299Packed 2299 r2299Den 1536 1172 207 := @join r2299Packed 2299 r2299Den 1536 768 404 122 85 r2299Part2 r2299Part3
private theorem r2299S0N2708 : Budget r2299Packed 2299 r2299Den 0 2708 303 := @join r2299Packed 2299 r2299Den 0 1536 1172 96 207 r2299S0N1536 r2299S1536N1172
theorem r2299 : (∑ j : Row, |coeff 2299 j|) ≤ 8/10^11 :=
  close_row 2299 (p:=r2299Packed) (d:=r2299Den) (b:=303) r2299Bits r2299Scale (by decide) r2299S0N2708
#print axioms r2299
end HopfSpec.MixedReport.FrozenRows.RowBatch
