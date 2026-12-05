import Round2uBatch1747P0
import Round2uBatch1747P1
import Round2uBatch1747P2
import Round2uBatch1747P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1747S0N1536 : Budget r1747Packed 1747 r1747Den 0 1536 96 := @join r1747Packed 1747 r1747Den 0 768 768 48 48 r1747Part0 r1747Part1
private theorem r1747S1536N1172 : Budget r1747Packed 1747 r1747Den 1536 1172 600 := @join r1747Packed 1747 r1747Den 1536 768 404 575 25 r1747Part2 r1747Part3
private theorem r1747S0N2708 : Budget r1747Packed 1747 r1747Den 0 2708 696 := @join r1747Packed 1747 r1747Den 0 1536 1172 96 600 r1747S0N1536 r1747S1536N1172
theorem r1747 : (∑ j : Row, |coeff 1747 j|) ≤ 8/10^11 :=
  close_row 1747 (p:=r1747Packed) (d:=r1747Den) (b:=696) r1747Bits r1747Scale (by decide) r1747S0N2708
#print axioms r1747
end HopfSpec.MixedReport.FrozenRows.RowBatch
