import Round2uBatch2580P0
import Round2uBatch2580P1
import Round2uBatch2580P2
import Round2uBatch2580P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2580S0N1536 : Budget r2580Packed 2580 r2580Den 0 1536 96 := @join r2580Packed 2580 r2580Den 0 768 768 48 48 r2580Part0 r2580Part1
private theorem r2580S1536N1172 : Budget r2580Packed 2580 r2580Den 1536 1172 680 := @join r2580Packed 2580 r2580Den 1536 768 404 48 632 r2580Part2 r2580Part3
private theorem r2580S0N2708 : Budget r2580Packed 2580 r2580Den 0 2708 776 := @join r2580Packed 2580 r2580Den 0 1536 1172 96 680 r2580S0N1536 r2580S1536N1172
theorem r2580 : (∑ j : Row, |coeff 2580 j|) ≤ 8/10^11 :=
  close_row 2580 (p:=r2580Packed) (d:=r2580Den) (b:=776) r2580Bits r2580Scale (by decide) r2580S0N2708
#print axioms r2580
end HopfSpec.MixedReport.FrozenRows.RowBatch
