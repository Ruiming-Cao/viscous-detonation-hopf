import Round2uBatch2045P0
import Round2uBatch2045P1
import Round2uBatch2045P2
import Round2uBatch2045P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2045S0N1536 : Budget r2045Packed 2045 r2045Den 0 1536 96 := @join r2045Packed 2045 r2045Den 0 768 768 48 48 r2045Part0 r2045Part1
private theorem r2045S1536N1172 : Budget r2045Packed 2045 r2045Den 1536 1172 415 := @join r2045Packed 2045 r2045Den 1536 768 404 390 25 r2045Part2 r2045Part3
private theorem r2045S0N2708 : Budget r2045Packed 2045 r2045Den 0 2708 511 := @join r2045Packed 2045 r2045Den 0 1536 1172 96 415 r2045S0N1536 r2045S1536N1172
theorem r2045 : (∑ j : Row, |coeff 2045 j|) ≤ 8/10^11 :=
  close_row 2045 (p:=r2045Packed) (d:=r2045Den) (b:=511) r2045Bits r2045Scale (by decide) r2045S0N2708
#print axioms r2045
end HopfSpec.MixedReport.FrozenRows.RowBatch
