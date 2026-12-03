import Round2uBatch0621P0
import Round2uBatch0621P1
import Round2uBatch0621P2
import Round2uBatch0621P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0621S0N1536 : Budget r0621Packed 621 r0621Den 0 1536 1687 := @join r0621Packed 621 r0621Den 0 768 768 311 1376 r0621Part0 r0621Part1
private theorem r0621S1536N1172 : Budget r0621Packed 621 r0621Den 1536 1172 1395 := @join r0621Packed 621 r0621Den 1536 768 404 1370 25 r0621Part2 r0621Part3
private theorem r0621S0N2708 : Budget r0621Packed 621 r0621Den 0 2708 3082 := @join r0621Packed 621 r0621Den 0 1536 1172 1687 1395 r0621S0N1536 r0621S1536N1172
theorem r0621 : (∑ j : Row, |coeff 621 j|) ≤ 8/10^11 :=
  close_row 621 (p:=r0621Packed) (d:=r0621Den) (b:=3082) r0621Bits r0621Scale (by decide) r0621S0N2708
#print axioms r0621
end HopfSpec.MixedReport.FrozenRows.RowBatch
