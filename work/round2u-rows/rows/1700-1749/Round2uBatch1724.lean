import Round2uBatch1724P0
import Round2uBatch1724P1
import Round2uBatch1724P2
import Round2uBatch1724P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1724S0N1536 : Budget r1724Packed 1724 r1724Den 0 1536 96 := @join r1724Packed 1724 r1724Den 0 768 768 48 48 r1724Part0 r1724Part1
private theorem r1724S1536N1172 : Budget r1724Packed 1724 r1724Den 1536 1172 439 := @join r1724Packed 1724 r1724Den 1536 768 404 414 25 r1724Part2 r1724Part3
private theorem r1724S0N2708 : Budget r1724Packed 1724 r1724Den 0 2708 535 := @join r1724Packed 1724 r1724Den 0 1536 1172 96 439 r1724S0N1536 r1724S1536N1172
theorem r1724 : (∑ j : Row, |coeff 1724 j|) ≤ 8/10^11 :=
  close_row 1724 (p:=r1724Packed) (d:=r1724Den) (b:=535) r1724Bits r1724Scale (by decide) r1724S0N2708
#print axioms r1724
end HopfSpec.MixedReport.FrozenRows.RowBatch
