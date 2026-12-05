import Round2uBatch0924P0
import Round2uBatch0924P1
import Round2uBatch0924P2
import Round2uBatch0924P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0924S0N1536 : Budget r0924Packed 924 r0924Den 0 1536 532 := @join r0924Packed 924 r0924Den 0 768 768 48 484 r0924Part0 r0924Part1
private theorem r0924S1536N1172 : Budget r0924Packed 924 r0924Den 1536 1172 618 := @join r0924Packed 924 r0924Den 1536 768 404 593 25 r0924Part2 r0924Part3
private theorem r0924S0N2708 : Budget r0924Packed 924 r0924Den 0 2708 1150 := @join r0924Packed 924 r0924Den 0 1536 1172 532 618 r0924S0N1536 r0924S1536N1172
theorem r0924 : (∑ j : Row, |coeff 924 j|) ≤ 8/10^11 :=
  close_row 924 (p:=r0924Packed) (d:=r0924Den) (b:=1150) r0924Bits r0924Scale (by decide) r0924S0N2708
#print axioms r0924
end HopfSpec.MixedReport.FrozenRows.RowBatch
