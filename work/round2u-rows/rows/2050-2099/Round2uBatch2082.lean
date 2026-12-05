import Round2uBatch2082P0
import Round2uBatch2082P1
import Round2uBatch2082P2
import Round2uBatch2082P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2082S0N1536 : Budget r2082Packed 2082 r2082Den 0 1536 96 := @join r2082Packed 2082 r2082Den 0 768 768 48 48 r2082Part0 r2082Part1
private theorem r2082S1536N1172 : Budget r2082Packed 2082 r2082Den 1536 1172 536 := @join r2082Packed 2082 r2082Den 1536 768 404 509 27 r2082Part2 r2082Part3
private theorem r2082S0N2708 : Budget r2082Packed 2082 r2082Den 0 2708 632 := @join r2082Packed 2082 r2082Den 0 1536 1172 96 536 r2082S0N1536 r2082S1536N1172
theorem r2082 : (∑ j : Row, |coeff 2082 j|) ≤ 8/10^11 :=
  close_row 2082 (p:=r2082Packed) (d:=r2082Den) (b:=632) r2082Bits r2082Scale (by decide) r2082S0N2708
#print axioms r2082
end HopfSpec.MixedReport.FrozenRows.RowBatch
