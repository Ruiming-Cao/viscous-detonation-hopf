import Round2uBatch2660P0
import Round2uBatch2660P1
import Round2uBatch2660P2
import Round2uBatch2660P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2660S0N1536 : Budget r2660Packed 2660 r2660Den 0 1536 96 := @join r2660Packed 2660 r2660Den 0 768 768 48 48 r2660Part0 r2660Part1
private theorem r2660S1536N1172 : Budget r2660Packed 2660 r2660Den 1536 1172 392 := @join r2660Packed 2660 r2660Den 1536 768 404 48 344 r2660Part2 r2660Part3
private theorem r2660S0N2708 : Budget r2660Packed 2660 r2660Den 0 2708 488 := @join r2660Packed 2660 r2660Den 0 1536 1172 96 392 r2660S0N1536 r2660S1536N1172
theorem r2660 : (∑ j : Row, |coeff 2660 j|) ≤ 8/10^11 :=
  close_row 2660 (p:=r2660Packed) (d:=r2660Den) (b:=488) r2660Bits r2660Scale (by decide) r2660S0N2708
#print axioms r2660
end HopfSpec.MixedReport.FrozenRows.RowBatch
