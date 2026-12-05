import Round2uBatch2540P0
import Round2uBatch2540P1
import Round2uBatch2540P2
import Round2uBatch2540P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2540S0N1536 : Budget r2540Packed 2540 r2540Den 0 1536 96 := @join r2540Packed 2540 r2540Den 0 768 768 48 48 r2540Part0 r2540Part1
private theorem r2540S1536N1172 : Budget r2540Packed 2540 r2540Den 1536 1172 972 := @join r2540Packed 2540 r2540Den 1536 768 404 48 924 r2540Part2 r2540Part3
private theorem r2540S0N2708 : Budget r2540Packed 2540 r2540Den 0 2708 1068 := @join r2540Packed 2540 r2540Den 0 1536 1172 96 972 r2540S0N1536 r2540S1536N1172
theorem r2540 : (∑ j : Row, |coeff 2540 j|) ≤ 8/10^11 :=
  close_row 2540 (p:=r2540Packed) (d:=r2540Den) (b:=1068) r2540Bits r2540Scale (by decide) r2540S0N2708
#print axioms r2540
end HopfSpec.MixedReport.FrozenRows.RowBatch
