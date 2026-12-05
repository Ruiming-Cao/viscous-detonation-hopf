import Round2uBatch2528P0
import Round2uBatch2528P1
import Round2uBatch2528P2
import Round2uBatch2528P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2528S0N1536 : Budget r2528Packed 2528 r2528Den 0 1536 96 := @join r2528Packed 2528 r2528Den 0 768 768 48 48 r2528Part0 r2528Part1
private theorem r2528S1536N1172 : Budget r2528Packed 2528 r2528Den 1536 1172 1199 := @join r2528Packed 2528 r2528Den 1536 768 404 48 1151 r2528Part2 r2528Part3
private theorem r2528S0N2708 : Budget r2528Packed 2528 r2528Den 0 2708 1295 := @join r2528Packed 2528 r2528Den 0 1536 1172 96 1199 r2528S0N1536 r2528S1536N1172
theorem r2528 : (∑ j : Row, |coeff 2528 j|) ≤ 8/10^11 :=
  close_row 2528 (p:=r2528Packed) (d:=r2528Den) (b:=1295) r2528Bits r2528Scale (by decide) r2528S0N2708
#print axioms r2528
end HopfSpec.MixedReport.FrozenRows.RowBatch
