import Round2uBatch1335P0
import Round2uBatch1335P1
import Round2uBatch1335P2
import Round2uBatch1335P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1335S0N1536 : Budget r1335Packed 1335 r1335Den 0 1536 317 := @join r1335Packed 1335 r1335Den 0 768 768 48 269 r1335Part0 r1335Part1
private theorem r1335S1536N1172 : Budget r1335Packed 1335 r1335Den 1536 1172 772 := @join r1335Packed 1335 r1335Den 1536 768 404 747 25 r1335Part2 r1335Part3
private theorem r1335S0N2708 : Budget r1335Packed 1335 r1335Den 0 2708 1089 := @join r1335Packed 1335 r1335Den 0 1536 1172 317 772 r1335S0N1536 r1335S1536N1172
theorem r1335 : (∑ j : Row, |coeff 1335 j|) ≤ 8/10^11 :=
  close_row 1335 (p:=r1335Packed) (d:=r1335Den) (b:=1089) r1335Bits r1335Scale (by decide) r1335S0N2708
#print axioms r1335
end HopfSpec.MixedReport.FrozenRows.RowBatch
