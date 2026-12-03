import Round2uBatch0263P0
import Round2uBatch0263P1
import Round2uBatch0263P2
import Round2uBatch0263P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0263S0N1536 : Budget r0263Packed 263 r0263Den 0 1536 1307 := @join r0263Packed 263 r0263Den 0 768 768 549 758 r0263Part0 r0263Part1
private theorem r0263S1536N1172 : Budget r0263Packed 263 r0263Den 1536 1172 770 := @join r0263Packed 263 r0263Den 1536 768 404 745 25 r0263Part2 r0263Part3
private theorem r0263S0N2708 : Budget r0263Packed 263 r0263Den 0 2708 2077 := @join r0263Packed 263 r0263Den 0 1536 1172 1307 770 r0263S0N1536 r0263S1536N1172
theorem r0263 : (∑ j : Row, |coeff 263 j|) ≤ 8/10^11 :=
  close_row 263 (p:=r0263Packed) (d:=r0263Den) (b:=2077) r0263Bits r0263Scale (by decide) r0263S0N2708
#print axioms r0263
end HopfSpec.MixedReport.FrozenRows.RowBatch
