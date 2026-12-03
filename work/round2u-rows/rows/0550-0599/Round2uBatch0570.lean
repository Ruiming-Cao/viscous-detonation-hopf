import Round2uBatch0570P0
import Round2uBatch0570P1
import Round2uBatch0570P2
import Round2uBatch0570P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0570S0N1536 : Budget r0570Packed 570 r0570Den 0 1536 3092 := @join r0570Packed 570 r0570Den 0 768 768 647 2445 r0570Part0 r0570Part1
private theorem r0570S1536N1172 : Budget r0570Packed 570 r0570Den 1536 1172 2284 := @join r0570Packed 570 r0570Den 1536 768 404 2258 26 r0570Part2 r0570Part3
private theorem r0570S0N2708 : Budget r0570Packed 570 r0570Den 0 2708 5376 := @join r0570Packed 570 r0570Den 0 1536 1172 3092 2284 r0570S0N1536 r0570S1536N1172
theorem r0570 : (∑ j : Row, |coeff 570 j|) ≤ 8/10^11 :=
  close_row 570 (p:=r0570Packed) (d:=r0570Den) (b:=5376) r0570Bits r0570Scale (by decide) r0570S0N2708
#print axioms r0570
end HopfSpec.MixedReport.FrozenRows.RowBatch
