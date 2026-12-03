import Round2uBatch0295P0
import Round2uBatch0295P1
import Round2uBatch0295P2
import Round2uBatch0295P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0295S0N1536 : Budget r0295Packed 295 r0295Den 0 1536 1291 := @join r0295Packed 295 r0295Den 0 768 768 514 777 r0295Part0 r0295Part1
private theorem r0295S1536N1172 : Budget r0295Packed 295 r0295Den 1536 1172 748 := @join r0295Packed 295 r0295Den 1536 768 404 723 25 r0295Part2 r0295Part3
private theorem r0295S0N2708 : Budget r0295Packed 295 r0295Den 0 2708 2039 := @join r0295Packed 295 r0295Den 0 1536 1172 1291 748 r0295S0N1536 r0295S1536N1172
theorem r0295 : (∑ j : Row, |coeff 295 j|) ≤ 8/10^11 :=
  close_row 295 (p:=r0295Packed) (d:=r0295Den) (b:=2039) r0295Bits r0295Scale (by decide) r0295S0N2708
#print axioms r0295
end HopfSpec.MixedReport.FrozenRows.RowBatch
