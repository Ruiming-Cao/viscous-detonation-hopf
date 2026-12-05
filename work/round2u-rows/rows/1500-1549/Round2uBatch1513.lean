import Round2uBatch1513P0
import Round2uBatch1513P1
import Round2uBatch1513P2
import Round2uBatch1513P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1513S0N1536 : Budget r1513Packed 1513 r1513Den 0 1536 159 := @join r1513Packed 1513 r1513Den 0 768 768 48 111 r1513Part0 r1513Part1
private theorem r1513S1536N1172 : Budget r1513Packed 1513 r1513Den 1536 1172 1434 := @join r1513Packed 1513 r1513Den 1536 768 404 1409 25 r1513Part2 r1513Part3
private theorem r1513S0N2708 : Budget r1513Packed 1513 r1513Den 0 2708 1593 := @join r1513Packed 1513 r1513Den 0 1536 1172 159 1434 r1513S0N1536 r1513S1536N1172
theorem r1513 : (∑ j : Row, |coeff 1513 j|) ≤ 8/10^11 :=
  close_row 1513 (p:=r1513Packed) (d:=r1513Den) (b:=1593) r1513Bits r1513Scale (by decide) r1513S0N2708
#print axioms r1513
end HopfSpec.MixedReport.FrozenRows.RowBatch
