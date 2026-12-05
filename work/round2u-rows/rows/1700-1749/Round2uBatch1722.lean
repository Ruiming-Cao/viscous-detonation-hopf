import Round2uBatch1722P0
import Round2uBatch1722P1
import Round2uBatch1722P2
import Round2uBatch1722P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1722S0N1536 : Budget r1722Packed 1722 r1722Den 0 1536 96 := @join r1722Packed 1722 r1722Den 0 768 768 48 48 r1722Part0 r1722Part1
private theorem r1722S1536N1172 : Budget r1722Packed 1722 r1722Den 1536 1172 1698 := @join r1722Packed 1722 r1722Den 1536 768 404 1672 26 r1722Part2 r1722Part3
private theorem r1722S0N2708 : Budget r1722Packed 1722 r1722Den 0 2708 1794 := @join r1722Packed 1722 r1722Den 0 1536 1172 96 1698 r1722S0N1536 r1722S1536N1172
theorem r1722 : (∑ j : Row, |coeff 1722 j|) ≤ 8/10^11 :=
  close_row 1722 (p:=r1722Packed) (d:=r1722Den) (b:=1794) r1722Bits r1722Scale (by decide) r1722S0N2708
#print axioms r1722
end HopfSpec.MixedReport.FrozenRows.RowBatch
