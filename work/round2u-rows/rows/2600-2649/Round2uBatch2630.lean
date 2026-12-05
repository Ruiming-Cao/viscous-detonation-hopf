import Round2uBatch2630P0
import Round2uBatch2630P1
import Round2uBatch2630P2
import Round2uBatch2630P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2630S0N1536 : Budget r2630Packed 2630 r2630Den 0 1536 96 := @join r2630Packed 2630 r2630Den 0 768 768 48 48 r2630Part0 r2630Part1
private theorem r2630S1536N1172 : Budget r2630Packed 2630 r2630Den 1536 1172 3234 := @join r2630Packed 2630 r2630Den 1536 768 404 48 3186 r2630Part2 r2630Part3
private theorem r2630S0N2708 : Budget r2630Packed 2630 r2630Den 0 2708 3330 := @join r2630Packed 2630 r2630Den 0 1536 1172 96 3234 r2630S0N1536 r2630S1536N1172
theorem r2630 : (∑ j : Row, |coeff 2630 j|) ≤ 8/10^11 :=
  close_row 2630 (p:=r2630Packed) (d:=r2630Den) (b:=3330) r2630Bits r2630Scale (by decide) r2630S0N2708
#print axioms r2630
end HopfSpec.MixedReport.FrozenRows.RowBatch
