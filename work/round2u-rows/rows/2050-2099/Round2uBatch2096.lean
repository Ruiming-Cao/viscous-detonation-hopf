import Round2uBatch2096P0
import Round2uBatch2096P1
import Round2uBatch2096P2
import Round2uBatch2096P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2096S0N1536 : Budget r2096Packed 2096 r2096Den 0 1536 96 := @join r2096Packed 2096 r2096Den 0 768 768 48 48 r2096Part0 r2096Part1
private theorem r2096S1536N1172 : Budget r2096Packed 2096 r2096Den 1536 1172 157 := @join r2096Packed 2096 r2096Den 1536 768 404 132 25 r2096Part2 r2096Part3
private theorem r2096S0N2708 : Budget r2096Packed 2096 r2096Den 0 2708 253 := @join r2096Packed 2096 r2096Den 0 1536 1172 96 157 r2096S0N1536 r2096S1536N1172
theorem r2096 : (∑ j : Row, |coeff 2096 j|) ≤ 8/10^11 :=
  close_row 2096 (p:=r2096Packed) (d:=r2096Den) (b:=253) r2096Bits r2096Scale (by decide) r2096S0N2708
#print axioms r2096
end HopfSpec.MixedReport.FrozenRows.RowBatch
