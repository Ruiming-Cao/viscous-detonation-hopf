import Round2uBatch2295P0
import Round2uBatch2295P1
import Round2uBatch2295P2
import Round2uBatch2295P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2295S0N1536 : Budget r2295Packed 2295 r2295Den 0 1536 96 := @join r2295Packed 2295 r2295Den 0 768 768 48 48 r2295Part0 r2295Part1
private theorem r2295S1536N1172 : Budget r2295Packed 2295 r2295Den 1536 1172 164 := @join r2295Packed 2295 r2295Den 1536 768 404 83 81 r2295Part2 r2295Part3
private theorem r2295S0N2708 : Budget r2295Packed 2295 r2295Den 0 2708 260 := @join r2295Packed 2295 r2295Den 0 1536 1172 96 164 r2295S0N1536 r2295S1536N1172
theorem r2295 : (∑ j : Row, |coeff 2295 j|) ≤ 8/10^11 :=
  close_row 2295 (p:=r2295Packed) (d:=r2295Den) (b:=260) r2295Bits r2295Scale (by decide) r2295S0N2708
#print axioms r2295
end HopfSpec.MixedReport.FrozenRows.RowBatch
