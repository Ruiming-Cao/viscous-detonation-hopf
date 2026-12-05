import Round2uBatch0961P0
import Round2uBatch0961P1
import Round2uBatch0961P2
import Round2uBatch0961P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0961S0N1536 : Budget r0961Packed 961 r0961Den 0 1536 1144 := @join r0961Packed 961 r0961Den 0 768 768 48 1096 r0961Part0 r0961Part1
private theorem r0961S1536N1172 : Budget r0961Packed 961 r0961Den 1536 1172 1390 := @join r0961Packed 961 r0961Den 1536 768 404 1365 25 r0961Part2 r0961Part3
private theorem r0961S0N2708 : Budget r0961Packed 961 r0961Den 0 2708 2534 := @join r0961Packed 961 r0961Den 0 1536 1172 1144 1390 r0961S0N1536 r0961S1536N1172
theorem r0961 : (∑ j : Row, |coeff 961 j|) ≤ 8/10^11 :=
  close_row 961 (p:=r0961Packed) (d:=r0961Den) (b:=2534) r0961Bits r0961Scale (by decide) r0961S0N2708
#print axioms r0961
end HopfSpec.MixedReport.FrozenRows.RowBatch
