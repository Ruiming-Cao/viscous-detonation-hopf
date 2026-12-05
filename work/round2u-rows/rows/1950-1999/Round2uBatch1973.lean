import Round2uBatch1973P0
import Round2uBatch1973P1
import Round2uBatch1973P2
import Round2uBatch1973P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1973S0N1536 : Budget r1973Packed 1973 r1973Den 0 1536 96 := @join r1973Packed 1973 r1973Den 0 768 768 48 48 r1973Part0 r1973Part1
private theorem r1973S1536N1172 : Budget r1973Packed 1973 r1973Den 1536 1172 505 := @join r1973Packed 1973 r1973Den 1536 768 404 480 25 r1973Part2 r1973Part3
private theorem r1973S0N2708 : Budget r1973Packed 1973 r1973Den 0 2708 601 := @join r1973Packed 1973 r1973Den 0 1536 1172 96 505 r1973S0N1536 r1973S1536N1172
theorem r1973 : (∑ j : Row, |coeff 1973 j|) ≤ 8/10^11 :=
  close_row 1973 (p:=r1973Packed) (d:=r1973Den) (b:=601) r1973Bits r1973Scale (by decide) r1973S0N2708
#print axioms r1973
end HopfSpec.MixedReport.FrozenRows.RowBatch
