import Round2uBatch1455P0
import Round2uBatch1455P1
import Round2uBatch1455P2
import Round2uBatch1455P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1455S0N1536 : Budget r1455Packed 1455 r1455Den 0 1536 213 := @join r1455Packed 1455 r1455Den 0 768 768 48 165 r1455Part0 r1455Part1
private theorem r1455S1536N1172 : Budget r1455Packed 1455 r1455Den 1536 1172 732 := @join r1455Packed 1455 r1455Den 1536 768 404 707 25 r1455Part2 r1455Part3
private theorem r1455S0N2708 : Budget r1455Packed 1455 r1455Den 0 2708 945 := @join r1455Packed 1455 r1455Den 0 1536 1172 213 732 r1455S0N1536 r1455S1536N1172
theorem r1455 : (∑ j : Row, |coeff 1455 j|) ≤ 8/10^11 :=
  close_row 1455 (p:=r1455Packed) (d:=r1455Den) (b:=945) r1455Bits r1455Scale (by decide) r1455S0N2708
#print axioms r1455
end HopfSpec.MixedReport.FrozenRows.RowBatch
