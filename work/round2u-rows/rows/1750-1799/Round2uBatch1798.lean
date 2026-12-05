import Round2uBatch1798P0
import Round2uBatch1798P1
import Round2uBatch1798P2
import Round2uBatch1798P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1798S0N1536 : Budget r1798Packed 1798 r1798Den 0 1536 96 := @join r1798Packed 1798 r1798Den 0 768 768 48 48 r1798Part0 r1798Part1
private theorem r1798S1536N1172 : Budget r1798Packed 1798 r1798Den 1536 1172 1441 := @join r1798Packed 1798 r1798Den 1536 768 404 1416 25 r1798Part2 r1798Part3
private theorem r1798S0N2708 : Budget r1798Packed 1798 r1798Den 0 2708 1537 := @join r1798Packed 1798 r1798Den 0 1536 1172 96 1441 r1798S0N1536 r1798S1536N1172
theorem r1798 : (∑ j : Row, |coeff 1798 j|) ≤ 8/10^11 :=
  close_row 1798 (p:=r1798Packed) (d:=r1798Den) (b:=1537) r1798Bits r1798Scale (by decide) r1798S0N2708
#print axioms r1798
end HopfSpec.MixedReport.FrozenRows.RowBatch
