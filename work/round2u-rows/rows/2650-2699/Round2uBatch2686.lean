import Round2uBatch2686P0
import Round2uBatch2686P1
import Round2uBatch2686P2
import Round2uBatch2686P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2686S0N1536 : Budget r2686Packed 2686 r2686Den 0 1536 96 := @join r2686Packed 2686 r2686Den 0 768 768 48 48 r2686Part0 r2686Part1
private theorem r2686S1536N1172 : Budget r2686Packed 2686 r2686Den 1536 1172 2190 := @join r2686Packed 2686 r2686Den 1536 768 404 48 2142 r2686Part2 r2686Part3
private theorem r2686S0N2708 : Budget r2686Packed 2686 r2686Den 0 2708 2286 := @join r2686Packed 2686 r2686Den 0 1536 1172 96 2190 r2686S0N1536 r2686S1536N1172
theorem r2686 : (∑ j : Row, |coeff 2686 j|) ≤ 8/10^11 :=
  close_row 2686 (p:=r2686Packed) (d:=r2686Den) (b:=2286) r2686Bits r2686Scale (by decide) r2686S0N2708
#print axioms r2686
end HopfSpec.MixedReport.FrozenRows.RowBatch
