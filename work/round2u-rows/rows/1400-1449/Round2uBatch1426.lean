import Round2uBatch1426P0
import Round2uBatch1426P1
import Round2uBatch1426P2
import Round2uBatch1426P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1426S0N1536 : Budget r1426Packed 1426 r1426Den 0 1536 512 := @join r1426Packed 1426 r1426Den 0 768 768 48 464 r1426Part0 r1426Part1
private theorem r1426S1536N1172 : Budget r1426Packed 1426 r1426Den 1536 1172 2393 := @join r1426Packed 1426 r1426Den 1536 768 404 2368 25 r1426Part2 r1426Part3
private theorem r1426S0N2708 : Budget r1426Packed 1426 r1426Den 0 2708 2905 := @join r1426Packed 1426 r1426Den 0 1536 1172 512 2393 r1426S0N1536 r1426S1536N1172
theorem r1426 : (∑ j : Row, |coeff 1426 j|) ≤ 8/10^11 :=
  close_row 1426 (p:=r1426Packed) (d:=r1426Den) (b:=2905) r1426Bits r1426Scale (by decide) r1426S0N2708
#print axioms r1426
end HopfSpec.MixedReport.FrozenRows.RowBatch
