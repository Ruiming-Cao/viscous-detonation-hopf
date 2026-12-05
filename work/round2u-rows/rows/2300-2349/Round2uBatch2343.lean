import Round2uBatch2343P0
import Round2uBatch2343P1
import Round2uBatch2343P2
import Round2uBatch2343P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2343S0N1536 : Budget r2343Packed 2343 r2343Den 0 1536 96 := @join r2343Packed 2343 r2343Den 0 768 768 48 48 r2343Part0 r2343Part1
private theorem r2343S1536N1172 : Budget r2343Packed 2343 r2343Den 1536 1172 263 := @join r2343Packed 2343 r2343Den 1536 768 404 48 215 r2343Part2 r2343Part3
private theorem r2343S0N2708 : Budget r2343Packed 2343 r2343Den 0 2708 359 := @join r2343Packed 2343 r2343Den 0 1536 1172 96 263 r2343S0N1536 r2343S1536N1172
theorem r2343 : (∑ j : Row, |coeff 2343 j|) ≤ 8/10^11 :=
  close_row 2343 (p:=r2343Packed) (d:=r2343Den) (b:=359) r2343Bits r2343Scale (by decide) r2343S0N2708
#print axioms r2343
end HopfSpec.MixedReport.FrozenRows.RowBatch
