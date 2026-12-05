import Round2uBatch0853P0
import Round2uBatch0853P1
import Round2uBatch0853P2
import Round2uBatch0853P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0853S0N1536 : Budget r0853Packed 853 r0853Den 0 1536 1266 := @join r0853Packed 853 r0853Den 0 768 768 48 1218 r0853Part0 r0853Part1
private theorem r0853S1536N1172 : Budget r0853Packed 853 r0853Den 1536 1172 1419 := @join r0853Packed 853 r0853Den 1536 768 404 1394 25 r0853Part2 r0853Part3
private theorem r0853S0N2708 : Budget r0853Packed 853 r0853Den 0 2708 2685 := @join r0853Packed 853 r0853Den 0 1536 1172 1266 1419 r0853S0N1536 r0853S1536N1172
theorem r0853 : (∑ j : Row, |coeff 853 j|) ≤ 8/10^11 :=
  close_row 853 (p:=r0853Packed) (d:=r0853Den) (b:=2685) r0853Bits r0853Scale (by decide) r0853S0N2708
#print axioms r0853
end HopfSpec.MixedReport.FrozenRows.RowBatch
