import Round2uBatch1297P0
import Round2uBatch1297P1
import Round2uBatch1297P2
import Round2uBatch1297P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1297S0N1536 : Budget r1297Packed 1297 r1297Den 0 1536 649 := @join r1297Packed 1297 r1297Den 0 768 768 48 601 r1297Part0 r1297Part1
private theorem r1297S1536N1172 : Budget r1297Packed 1297 r1297Den 1536 1172 1355 := @join r1297Packed 1297 r1297Den 1536 768 404 1330 25 r1297Part2 r1297Part3
private theorem r1297S0N2708 : Budget r1297Packed 1297 r1297Den 0 2708 2004 := @join r1297Packed 1297 r1297Den 0 1536 1172 649 1355 r1297S0N1536 r1297S1536N1172
theorem r1297 : (∑ j : Row, |coeff 1297 j|) ≤ 8/10^11 :=
  close_row 1297 (p:=r1297Packed) (d:=r1297Den) (b:=2004) r1297Bits r1297Scale (by decide) r1297S0N2708
#print axioms r1297
end HopfSpec.MixedReport.FrozenRows.RowBatch
