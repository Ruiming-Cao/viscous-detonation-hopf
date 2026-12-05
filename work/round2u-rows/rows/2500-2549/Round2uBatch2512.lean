import Round2uBatch2512P0
import Round2uBatch2512P1
import Round2uBatch2512P2
import Round2uBatch2512P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2512S0N1536 : Budget r2512Packed 2512 r2512Den 0 1536 96 := @join r2512Packed 2512 r2512Den 0 768 768 48 48 r2512Part0 r2512Part1
private theorem r2512S1536N1172 : Budget r2512Packed 2512 r2512Den 1536 1172 1046 := @join r2512Packed 2512 r2512Den 1536 768 404 48 998 r2512Part2 r2512Part3
private theorem r2512S0N2708 : Budget r2512Packed 2512 r2512Den 0 2708 1142 := @join r2512Packed 2512 r2512Den 0 1536 1172 96 1046 r2512S0N1536 r2512S1536N1172
theorem r2512 : (∑ j : Row, |coeff 2512 j|) ≤ 8/10^11 :=
  close_row 2512 (p:=r2512Packed) (d:=r2512Den) (b:=1142) r2512Bits r2512Scale (by decide) r2512S0N2708
#print axioms r2512
end HopfSpec.MixedReport.FrozenRows.RowBatch
