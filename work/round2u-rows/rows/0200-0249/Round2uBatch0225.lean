import Round2uBatch0225P0
import Round2uBatch0225P1
import Round2uBatch0225P2
import Round2uBatch0225P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0225S0N1536 : Budget r0225Packed 225 r0225Den 0 1536 2231 := @join r0225Packed 225 r0225Den 0 768 768 925 1306 r0225Part0 r0225Part1
private theorem r0225S1536N1172 : Budget r0225Packed 225 r0225Den 1536 1172 1410 := @join r0225Packed 225 r0225Den 1536 768 404 1385 25 r0225Part2 r0225Part3
private theorem r0225S0N2708 : Budget r0225Packed 225 r0225Den 0 2708 3641 := @join r0225Packed 225 r0225Den 0 1536 1172 2231 1410 r0225S0N1536 r0225S1536N1172
theorem r0225 : (∑ j : Row, |coeff 225 j|) ≤ 8/10^11 :=
  close_row 225 (p:=r0225Packed) (d:=r0225Den) (b:=3641) r0225Bits r0225Scale (by decide) r0225S0N2708
#print axioms r0225
end HopfSpec.MixedReport.FrozenRows.RowBatch
