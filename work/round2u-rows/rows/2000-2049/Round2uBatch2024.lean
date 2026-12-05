import Round2uBatch2024P0
import Round2uBatch2024P1
import Round2uBatch2024P2
import Round2uBatch2024P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2024S0N1536 : Budget r2024Packed 2024 r2024Den 0 1536 96 := @join r2024Packed 2024 r2024Den 0 768 768 48 48 r2024Part0 r2024Part1
private theorem r2024S1536N1172 : Budget r2024Packed 2024 r2024Den 1536 1172 230 := @join r2024Packed 2024 r2024Den 1536 768 404 205 25 r2024Part2 r2024Part3
private theorem r2024S0N2708 : Budget r2024Packed 2024 r2024Den 0 2708 326 := @join r2024Packed 2024 r2024Den 0 1536 1172 96 230 r2024S0N1536 r2024S1536N1172
theorem r2024 : (∑ j : Row, |coeff 2024 j|) ≤ 8/10^11 :=
  close_row 2024 (p:=r2024Packed) (d:=r2024Den) (b:=326) r2024Bits r2024Scale (by decide) r2024S0N2708
#print axioms r2024
end HopfSpec.MixedReport.FrozenRows.RowBatch
