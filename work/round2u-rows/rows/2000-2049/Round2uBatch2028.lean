import Round2uBatch2028P0
import Round2uBatch2028P1
import Round2uBatch2028P2
import Round2uBatch2028P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2028S0N1536 : Budget r2028Packed 2028 r2028Den 0 1536 96 := @join r2028Packed 2028 r2028Den 0 768 768 48 48 r2028Part0 r2028Part1
private theorem r2028S1536N1172 : Budget r2028Packed 2028 r2028Den 1536 1172 212 := @join r2028Packed 2028 r2028Den 1536 768 404 187 25 r2028Part2 r2028Part3
private theorem r2028S0N2708 : Budget r2028Packed 2028 r2028Den 0 2708 308 := @join r2028Packed 2028 r2028Den 0 1536 1172 96 212 r2028S0N1536 r2028S1536N1172
theorem r2028 : (∑ j : Row, |coeff 2028 j|) ≤ 8/10^11 :=
  close_row 2028 (p:=r2028Packed) (d:=r2028Den) (b:=308) r2028Bits r2028Scale (by decide) r2028S0N2708
#print axioms r2028
end HopfSpec.MixedReport.FrozenRows.RowBatch
