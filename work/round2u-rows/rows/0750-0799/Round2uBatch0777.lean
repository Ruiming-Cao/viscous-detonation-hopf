import Round2uBatch0777P0
import Round2uBatch0777P1
import Round2uBatch0777P2
import Round2uBatch0777P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0777S0N1536 : Budget r0777Packed 777 r0777Den 0 1536 1446 := @join r0777Packed 777 r0777Den 0 768 768 50 1396 r0777Part0 r0777Part1
private theorem r0777S1536N1172 : Budget r0777Packed 777 r0777Den 1536 1172 1456 := @join r0777Packed 777 r0777Den 1536 768 404 1431 25 r0777Part2 r0777Part3
private theorem r0777S0N2708 : Budget r0777Packed 777 r0777Den 0 2708 2902 := @join r0777Packed 777 r0777Den 0 1536 1172 1446 1456 r0777S0N1536 r0777S1536N1172
theorem r0777 : (∑ j : Row, |coeff 777 j|) ≤ 8/10^11 :=
  close_row 777 (p:=r0777Packed) (d:=r0777Den) (b:=2902) r0777Bits r0777Scale (by decide) r0777S0N2708
#print axioms r0777
end HopfSpec.MixedReport.FrozenRows.RowBatch
