import Round2uBatch2631P0
import Round2uBatch2631P1
import Round2uBatch2631P2
import Round2uBatch2631P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2631S0N1536 : Budget r2631Packed 2631 r2631Den 0 1536 96 := @join r2631Packed 2631 r2631Den 0 768 768 48 48 r2631Part0 r2631Part1
private theorem r2631S1536N1172 : Budget r2631Packed 2631 r2631Den 1536 1172 1019 := @join r2631Packed 2631 r2631Den 1536 768 404 48 971 r2631Part2 r2631Part3
private theorem r2631S0N2708 : Budget r2631Packed 2631 r2631Den 0 2708 1115 := @join r2631Packed 2631 r2631Den 0 1536 1172 96 1019 r2631S0N1536 r2631S1536N1172
theorem r2631 : (∑ j : Row, |coeff 2631 j|) ≤ 8/10^11 :=
  close_row 2631 (p:=r2631Packed) (d:=r2631Den) (b:=1115) r2631Bits r2631Scale (by decide) r2631S0N2708
#print axioms r2631
end HopfSpec.MixedReport.FrozenRows.RowBatch
